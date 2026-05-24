From: "sun617" <sun617@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?nixos/opencloud:_6.2_=E2=86=92_7.0_silently_breaks_existing_ins?= =?utf-8?q?talls_(missing_sharing.service=5Faccount_in_opencloud.yaml)?=
Date: Sun, 24 May 2026 16:30:04 +0000
Message-ID: <523669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523669
X-GitHub-Login: sun617
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- nixos-unstable, after #522661 (`opencloud: 6.2.0 -> 7.0`, merged 2026-05-21).
- Reproduced on `26.05.20260523.2991645`.

### Describe the bug

OpenCloud 7.0 made the `sharing` service's `service_account` block mandatory (upstream opencloud-eu/opencloud#2735). Existing NixOS installs that were initialised on 6.x via `services.opencloud.enable = true` ship a `/etc/opencloud/opencloud.yaml` that populates `service_account: {id, secret}` for every service *except* `sharing:`. After the daily flake.lock sync pulled in 7.0, the unit crash-loops:
```
The service account id has not been configured for sharing. Make sure your /etc/opencloud
config contains the proper values (e.g. by using 'opencloud init --diff' and applying the
patch or setting a value manually in the config/corresponding environment variable).
```
→ 5 quick restarts → `start-limit-hit` → `opencloud.service` ends up in `failed`. Same crash is reported widely in other distros' issue trackers (opencloud-eu/opencloud#2811, truenas/apps#5027, community-scripts/ProxmoxVE#14650).

The version bump PR (#522661) is a plain `version =` change with no release-notes entry, no module migration, and no documentation update. The `services.opencloud` module also has no mechanism to reconcile an out-of-date `opencloud.yaml` because the only writer of that file is the `opencloud-init-config.service` oneshot, which is gated on the file not yet existing — `nixos/modules/services/web-apps/opencloud.nix:180-203`:
```nix
opencloud-init-config = lib.mkIf (cfg.settings.opencloud or { } == { }) {
  …
  script = ''
    config="''${OC_CONFIG_DIR}/opencloud.yaml"
    if [ ! -e "$config" ]; then
      echo "Provisioning initial OpenCloud config..."
      opencloud init --insecure "''${OC_INSECURE:false}" --config-path "''${OC_CONFIG_DIR}"
      chown ${cfg.user}:${cfg.group} "$config"
    fi
  '';
};
```
So on a host that was initialised pre-7.0, that script does nothing on subsequent boots and the `opencloud.yaml` is never migrated — every existing user hits this on the next `nixos-rebuild switch`.

### Steps to reproduce

1. On any earlier nixpkgs rev, enable `services.opencloud` with the defaults documented in `nixos/modules/services/web-apps/opencloud.md`. Let it boot at least once so `opencloud init` writes `/etc/opencloud/opencloud.yaml`.
2. Update nixpkgs past #522661 (which brings opencloud to 7.0).
3. `sudo nixos-rebuild switch` → `opencloud.service` enters `failed` with the error above.

### Expected behaviour

`nixos-rebuild switch` to a 7.0 evaluation either:

- migrates the existing `opencloud.yaml` (e.g. copies an existing `service_account` block into `sharing:` from a sibling service — the same one-line migration `community-scripts/ProxmoxVE#14650` applies for their auto-upgrade), **or**
- the module documents the required manual step (set `SHARING_SERVICE_ACCOUNT_ID` / `SHARING_SERVICE_ACCOUNT_SECRET`, or declare it via `services.opencloud.settings.sharing.service_account`), **or**
- nixpkgs at least carries a release-notes entry pointing operators at the upstream upgrade guide: https://docs.opencloud.eu/docs/admin/maintenance/upgrade/upgrade-guide/#verify-configuration-changes

### Relevant log output
```console
opencloud[…]: The service account id has not been configured for sharing. Make sure your
              /etc/opencloud config contains the proper values …
systemd[1]: opencloud.service: Main process exited, code=exited, status=1/FAILURE
systemd[1]: opencloud.service: Failed with result 'exit-code'.
systemd[1]: opencloud.service: Scheduled restart job, restart counter is at 5.
systemd[1]: opencloud.service: Start request repeated too quickly.
systemd[1]: opencloud.service: Failed with result 'start-limit-hit'.
systemd[1]: Failed to start OpenCloud …
```
### Workaround

Either of these unblock the host without touching `/etc/opencloud/opencloud.yaml`:
```nix
# 1. Declarative — uses the existing `settings` escape hatch.
#    Creates /etc/opencloud/sharing.yaml; restart-trigger fires automatically.
services.opencloud.settings.sharing.service_account.service_account_id =
  "<paste service_account_id from any other section of /etc/opencloud/opencloud.yaml>";
# Put the secret in services.opencloud.environmentFile as:
#   SHARING_SERVICE_ACCOUNT_SECRET="<paste matching secret>"
```
```nix
# 2. Env-vars only — nothing in /nix/store.
services.opencloud.environment.SHARING_SERVICE_ACCOUNT_ID = "<…>";
# + SHARING_SERVICE_ACCOUNT_SECRET via environmentFile
```
The Proxmox community-scripts PR (community-scripts/ProxmoxVE#14650) is also a useful reference — it does the equivalent migration in-place with `sed` against `/etc/opencloud/opencloud.yaml` during the version bump.

### Proposed fix

A few possible directions, ordered roughly by invasiveness:

1. **Module-side migration** (closest to what community-scripts ships): extend `opencloud-init-config.service` so that, if `/etc/opencloud/opencloud.yaml` exists but has no `service_account` block under `sharing:`, it copies the one from any sibling service. One-line behaviour change, idempotent, no extra config surface.
2. **Document** in `nixos/modules/services/web-apps/opencloud.md` (and a `nixos/doc/manual/release-notes/rl-26.05.section.md` entry) that 6 → 7 requires `services.opencloud.settings.sharing.service_account.service_account_id` (or `SHARING_SERVICE_ACCOUNT_ID` / `_SECRET` env vars), with a pointer to upstream's `opencloud init --diff`.
3. Add a NixOS test that initialises on a hypothetical 6.x package, switches to 7.x, and asserts the service stays up — would have caught this in the bump PR.

### Additional context

- Upstream change introducing the requirement: opencloud-eu/opencloud#2735
- Upstream bug tracking the upgrade pain: opencloud-eu/opencloud#2811
- Same issue in other distros: truenas/apps#5027, community-scripts/ProxmoxVE#14650
- Bump PR that didn't include migration: #522661
- Related earlier nixpkgs issue (different field but same root cause — module relies on `opencloud init` for first-boot bootstrap and never migrates afterwards): #485275

### System metadata

- system: `x86_64-linux`
- host os: `Linux 7.0.3, NixOS, 26.05 (Yarara), 26.05.20260523.2991645`

### Notify maintainers

@christoph-heiss @K900

---
GitHub: https://github.com/NixOS/nixpkgs/issues/523669
