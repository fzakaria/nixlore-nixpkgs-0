From: "0x57e11a" <0x57e11a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Thu, 03 Dec 2026 16:12:04 +0000
Message-ID: <552103.c7384437600@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-7384437600
X-GitHub-Login: 0x57e11a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kevinbader

please read nixpkgs' `CONTRIBUTING.md`, specifically the [`Use of LLM output in prose`](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#use-of-llm-output-in-prose) section, which states "In general, and subject to the exemptions below, prose in pull request descriptions, comments, and reviews, as well as in commit message bodies (after the first line), must not contain LLM output. Manually selected quotes of relevant code, discussion, or documentation (e.g. from an upstream) are exempt from this."

at least have the decency read the output of the slop machine before copy pasting it in the send box

> **Warning on `ExecReload = kill -HUP $MAINPID` ([nixos/stalwart: update module for 0.16/1.0+ #552103 (comment)](https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4740090783)):** Please don't apply that suggestion—Stalwart `1.2.0` does **not** catch `SIGHUP` (`crates/utils/src/lib.rs` `wait_for_shutdown()` only traps `SIGTERM`/`SIGINT`, and live `/proc/<pid>/status` shows `SIGHUP` bit 0 = `0`), so `systemctl reload stalwart` / ACME `reloadServices` will terminate Stalwart. Reloading requires invoking Stalwart's JMAP `Action` (`ReloadTlsCertificates` / `ReloadSettings`) via `stalwart-cli`, which natively calls `sd_notify(RELOADING=1)` / `READY=1`.

yeah this just. isn't true
while yes, it should be gated behind a version check, stalwart 1.2.2 handles `SIGHUP` and reloads TLS certs and the DataStore

> Quote `"$url"` and `STALWART_PASSWORD="$(${config.systemd.package}/bin/systemd-creds cat ...)"` in `stalwart-provision`,

in the former, yes, but not necessary in the latter

> and consider a default `timeout` (e.g. `120`) so the `while :;` loop cannot hang indefinitely.

if someone wants a timeout, they will set one. no timeout is the most unintrusive option

> After this one's been merged, I'll create these follow-up PRs:
>
> 1. **Zero-downtime `ExecReload` via `stalwart-cli`, configurable `provision.actions` (including `UpdateApps` so freshly provisioned `Application` WebUI doesn't 404 and `ReloadTlsCertificates`), and optional first-boot `bootstrapInRecoveryMode`** (on an empty RocksDB, normal-mode boot binds Stalwart's default listeners `:443`/`:995`/`:4190`/`*:8080`, and `ReloadSettings` does not rebind changed `NetworkListener` sockets until restart).

why as a separate PR? you can ask. i'll just... add it?

> 2. **Automatic ephemeral per-boot `$6$`-hashed provisioning auth** when `admin.enable = false` (avoiding a static plaintext password in `STALWART_RECOVERY_ADMIN` in `/proc/<pid>/environ` active on every listener) + **runtime `{"@credential": "<name>"}` stdin resolution** so `agenix`/`sops-nix`/`systemd-creds` can populate string secrets like `PasswordCredential.secret` without touching `/nix/store`.

- `/proc/<pid>/environ` is `r--------`, you already need to be running as either stalwart or root to read it. not a bad idea to provide an *option* to runtime-generate a fallback admin password, though
- i have already been working on adding a feature to let you securely read credentials for passwords/whatever else has plaintext secrets
