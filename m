From: "isaacthekind" <isaacthekind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kanidm_1_12: provisioning gets 403 setting a basic secret on a fresh database
Date: Thu, 10 Dec 2026 21:00:14 +0000
Message-ID: <600494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600494
X-GitHub-Login: isaacthekind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

Since 1.12.2, `kanidm-provision` fails on the first start of a fresh database when an OAuth2 system has `basicSecretFile`. The PATCH to `/v1/oauth2/<name>/_basic_secret` returns 403 `accessdenied`. A second start of `kanidmd` works.

1.12.2 raised `DOMAIN_TGT_PATCH_LEVEL` to 3. On the start that crosses it, `reload_domain_info_version` reruns `migrate_domain_1_11_to_1_12` inside the reload that follows the ACP append in `pkgs/servers/kanidm/provision-patches/1_12/oauth2-basic-secret-modify.patch` (`migrations.rs`, line 224). The rerun rewrites `idm_acp_oauth2_manage` from the builtin definition, which drops `oauth2_rs_basic_secret` from `acp_create_attr` and `acp_modify_presentattr`. On later starts the level is already 3, so the append sticks.

Applying the two appends after that reload should keep them. I haven't built that.

### Steps to reproduce

1. Start `kanidmWithSecretProvisioning_1_12` on an empty database.
2. Run `kanidm-provision` as `idm_admin` with one OAuth2 system that has `basicSecretFile`.
3. It fails with 403 after `Updating /v1/oauth2/<name>/_basic_secret`. A database backup shows the attribute missing from the ACP's create and modify-present lists.
4. Restart `kanidmd` and run it again: it succeeds, and the backup shows the attribute in both lists.

### Expected behaviour

Provisioning sets the basic secret on the first start.

### Relevant log output
```console
Error:
   0: Server returned unsuccessful HTTP status (403 Forbidden)

Location:
   src/client.rs:35

Note: "accessdenied"
```
### Additional context

Master's 1.12.3 carries the same patch and keeps `PATCH_LEVEL_3`. This is the reset of oddlama/kanidm-provision#14 again, now from the patch-level rerun.

### System metadata

- system: `"x86_64-linux"`
- nixpkgs: `4533d9293756b63904b7238acb84ac8fe4c8c2c4`
- kanidm 1.12.2, kanidm-provision 1.3.0

### Notify maintainers

@adamcstephens @Flakebi @herbetom @oddlama

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

Assisted-by: Claude Code (claude-opus-5-5, claude-sonnet-5-5)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600494
