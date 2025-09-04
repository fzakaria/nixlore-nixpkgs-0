From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: patch getopt path at build time
Date: Thu, 04 Sep 2025 18:42:29 +0000
Message-ID: <440224.r3186678216@nixpkgs.nixlore.dev>
In-Reply-To: <440224@nixpkgs.nixlore.dev>
References: <440224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440224#pullrequestreview-3186678216
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR patches the getopt path directly into Ceph's shell scripts during package build time, eliminating the dependency on the NixOS module to provide getopt via systemd's path.

- Adds getopt as a build dependency to the Ceph package
- Patches shell scripts to use absolute paths to getopt binary
- Removes getopt from the systemd service path in the NixOS module

### Reviewed Changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated 1 comment.

| File | Description |
| ---- | ----------- |
| pkgs/tools/filesystems/ceph/default.nix | Adds getopt dependency and patches shell scripts with absolute getopt paths |
| nixos/modules/services/network-filesystems/ceph.nix | Removes getopt from systemd service path since it's now hardcoded in scripts |

---

**Tip:** Customize your code reviews with copilot-instructions.md. Create the file </NixOS/nixpkgs/new/master/.github?filename=copilot-instructions.md> or learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
