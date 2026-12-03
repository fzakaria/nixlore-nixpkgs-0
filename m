From: "kevinbader" <kevinbader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Thu, 03 Dec 2026 08:39:17 +0000
Message-ID: <552103.c7372559533@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-7372559533
X-GitHub-Login: kevinbader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this PR @0x57e11a!

### Re: @Erithax / @andir, why the `ApiKey` disappears on `stalwart-provision`

Confirming @andir's comment: this is `stalwart-cli`'s `upsert` semantics rather than a NixOS bug. In Stalwart, `Password`, `ApiKey`, `AppPassword`, and `Passkey` all live together inside the `Account.credentials` `objectList` (`crates/jmap/src/registry/mapping/principal.rs`), and `stalwart-cli`'s `upsert` sends the full `credentials` field on every run—replacing the entire list with just your declared `Password` entry (the same happens to WebAdmin-added `aliases`, or `otpUrl` TOTP on the `Password` entry).

For now, the only workaround with stock `stalwart-cli` is omitting `credentials` from Nix-provisioned `Account` objects once created. I've opened an upstream feature proposal with a working prototype adding additive `mergeFields` support to `stalwart-cli apply`:
- https://support.stalw.art/t/pr-stalwart-cli-apply-additive-mergefields-for-upsert-reconcile-preserve-webadmin-aliases-totp-apikeys/2714

### Small fixes worth considering before merging #552103

1. **Warning on `ExecReload = kill -HUP $MAINPID` (https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4740090783):** Please don't apply that suggestion—Stalwart `1.2.0` does **not** catch `SIGHUP` (`crates/utils/src/lib.rs` `wait_for_shutdown()` only traps `SIGTERM`/`SIGINT`, and live `/proc/<pid>/status` shows `SIGHUP` bit 0 = `0`), so `systemctl reload stalwart` / ACME `reloadServices` will terminate Stalwart. Reloading requires invoking Stalwart's JMAP `Action` (`ReloadTlsCertificates` / `ReloadSettings`) via `stalwart-cli`, which natively calls `sd_notify(RELOADING=1)` / `READY=1`.
2. **`default.nix` (`openFirewall`):** `parsePorts (cfg.provision.objects.NetworkListener.objects or [ ])` (and `cfg.settings.server.listener or [ ]`) passes `[ ]` to `lib.mapAttrsToList`, which throws a type error if `openFirewall = true` and no listeners are defined—should be `or { }`.
3. **`default.nix` (`ExecStart` / `systemPackages`):**
   - Add explicit `exec` and `${config.systemd.package}/bin/systemd-creds` in `ExecStart` so `MainPID` is `stalwart` directly under `Type = "notify"`.
   - Use `cfg.provision.package` instead of hardcoded `pkgs.stalwart-cli` in `environment.systemPackages`.
4. **`provision.nix`:**
   - Set `RemainAfterExit = true` on `stalwart-provision.service` so downstream units/health checks see it as `active (exited)` instead of `inactive`.
   - Use `passAsFile = [ "unsorted" ];` in `pkgs.runCommand` and have `provision-check-sort.lua` read from the file path instead of `argv[1]` (larger plans hit Linux's 128 KiB `MAX_ARG_STRLEN`).
   - Quote `"$url"` and `STALWART_PASSWORD="$(${config.systemd.package}/bin/systemd-creds cat ...)"` in `stalwart-provision`, and consider a default `timeout` (e.g. `120`) so the `while :;` loop cannot hang indefinitely.
   - Add `default = { };` on `singletons`/`objects` and explicit `default = null;` on `objects.<name>.scope`.
   - In `provision-check-sort.lua`: `if vty == nil` (line 255, currently `if not vty`, which reports `unknown key` instead of reaching the `serverSet` check for `vty == false`) and `return recursearch(beh.of, val, parent)` in the `nullable` branch so nullable `list`/`set` fields aren't dropped.
5. **`stalwart.md`:** A few 0.16 field names in the examples fail 1.0+ schema validation: `Domain.isEnabled` → `enable`, `EmailAlias.enabled` → `enable`, `roles = variant "Administrator"` → `"Admin"`, and `Http.useXForwarded = true` → `clientIpSource = "xForwardedFor"`.

### Follow-up PRs

After this one's been merged, I'll create these follow-up PRs:

1. **Zero-downtime `ExecReload` via `stalwart-cli`, configurable `provision.actions` (including `UpdateApps` so freshly provisioned `Application` WebUI doesn't 404 and `ReloadTlsCertificates`), and optional first-boot `bootstrapInRecoveryMode`** (on an empty RocksDB, normal-mode boot binds Stalwart's default listeners `:443`/`:995`/`:4190`/`*:8080`, and `ReloadSettings` does not rebind changed `NetworkListener` sockets until restart).
2. **Automatic ephemeral per-boot `$6$`-hashed provisioning auth** when `admin.enable = false` (avoiding a static plaintext password in `STALWART_RECOVERY_ADMIN` in `/proc/<pid>/environ` active on every listener) + **runtime `{"@credential": "<name>"}` stdin resolution** so `agenix`/`sops-nix`/`systemd-creds` can populate string secrets like `PasswordCredential.secret` without touching `/nix/store`.
3. **`mergeFields` option in `provision.nix`** once upstream `stalwart-cli` supports it.
