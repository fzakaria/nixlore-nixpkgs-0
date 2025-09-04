From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: compile with systemd support flag
Date: Thu, 04 Sep 2025 18:42:15 +0000
Message-ID: <440226.r3186677577@nixpkgs.nixlore.dev>
In-Reply-To: <440226@nixpkgs.nixlore.dev>
References: <440226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440226#pullrequestreview-3186677577
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR enables systemd support in the Ceph package by turning on the `WITH_SYSTEMD=ON` flag, which generates systemd unit files and improves journald logging. The change includes a backported fix to ensure unit files are properly prefixed with the Nix store path instead of hardcoded system paths.

- Enable systemd support compilation flag with conditional withSystemd parameter
- Backport upstream fix for systemd unit file prefix installation
- Add systemd dependency and configuration for proper unit file generation

### Reviewed Changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/tools/filesystems/ceph/default.nix | Add systemd dependency, withSystemd parameter, and enable systemd compilation with proper configuration |
| pkgs/tools/filesystems/ceph/ceph-systemd-prefix.patch | Backported patch fixing systemd unit file paths to use CMAKE_INSTALL_PREFIX instead of hardcoded /usr paths |

---

**Tip:** Customize your code reviews with copilot-instructions.md. Create the file </NixOS/nixpkgs/new/master/.github?filename=copilot-instructions.md> or learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
