From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: improve and refactor for better understanding
Date: Sat, 16 May 2026 12:06:16 +0000
Message-ID: <520875.r4303618782@nixpkgs.nixlore.dev>
In-Reply-To: <520875@nixpkgs.nixlore.dev>
References: <520875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520875#pullrequestreview-4303618782
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR refactors the NixOS gitlab-runner podman-runner test setup: job-image definitions are extracted out of `default.nix` into a new `job-images.nix`, the prebuild script is split (a sourceable profile/entrypoint moved into a new `scripts/init.nix`), file layout is reorganized (new `common-root` and per-image `nix-image`/`ubuntu-image` directories with passwd/group/nsswitch/nix.conf), a `copy-to-nix-store.nix` helper is added (and wired to a `update-nix-daemon-store` systemd oneshot), and the default docker network mode is changed from `host` to `bridge`. The Nix base image rev is bumped from 2.32.4 to 2.34.7 and the alpine job image is removed.

**Changes:**
- Refactor job-image construction into `job-images.nix` and add `scripts/init.nix` providing shared `profile`/`entrypoint`/`profileExec` shell helpers.
- Add `scripts/copy-to-nix-store.nix` plus a `update-nix-daemon-store` oneshot service to seed the `nix-daemon-store` podman volume.
- Reorganize image-specific root files under `files/common-root`, `files/nix-image`, `files/ubuntu-image`; switch `--docker-network-mode` from `host` to `bridge`; bump pinned Nix to 2.34.7.

### Reviewed changes

Copilot reviewed 18 out of 21 changed files in this pull request and generated 9 comments.

Show a summary per file
| File | Description |
| ---- | ----------- |
| nixos/tests/gitlab/runner/podman-runner/default.nix | Removes inline job images/envs, wires in `job-images.nix`, adds `update-nix-daemon-store` service, changes network mode to bridge, bumps nix to 2.34.7 |
| nixos/tests/gitlab/runner/podman-runner/job-images.nix | New module assembling job container images, env vars, extra/fake-root commands |
| nixos/tests/gitlab/runner/podman-runner/scripts/init.nix | New profile/entrypoint/profileExec shell scripts shared by job images |
| nixos/tests/gitlab/runner/podman-runner/scripts/prebuild.nix | Replaces inline nix.conf handling with sourcing of profile script; renames `CI_CUSTOM_SCRATCH_DIR` |
| nixos/tests/gitlab/runner/podman-runner/scripts/copy-to-nix-store.nix | New script copying gc roots from the nix-daemon image into the podman volume |
| nixos/tests/gitlab/runner/podman-runner/nix-image.nix | Drops obsolete gcroots symlink |
| nixos/tests/gitlab/runner/podman-runner/files/default.nix | Replaces `basicRoot`/`nixConfig` with `commonRoot`, `nixImage`, `alpineImage`, `ubuntuImage` derivations |
| nixos/tests/gitlab/runner/podman-runner/files/common-root/etc/* | New shared root files (passwd, group, nsswitch.conf, nix.conf, gitconfig, process-compose settings) |
| nixos/tests/gitlab/runner/podman-runner/files/nix-image/etc/* | Per-image passwd/group/nsswitch.conf for the nix job image |
| nixos/tests/gitlab/runner/podman-runner/files/ubuntu-image/etc/* | Per-image passwd/group for the ubuntu job image |
| nixos/tests/gitlab/runner/podman-runner/files/containers/etc/containers/registries.conf{,.d/000-shortnames.conf}, storage.conf | Expanded comments and short-name aliases |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
