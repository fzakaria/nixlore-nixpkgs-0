From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Tracking]: Deprecate the NixOS activation script
Date: Tue, 30 Dec 2025 12:56:37 +0000
Message-ID: <475305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475305
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recently, we have increasingly been moving towards using native systemd features (services, mount units, tmpfiles, etc) instead of the activation script. This has several benefits:
* increased parallelism
* better ordering mechanisms instead of the clunky "strings with dependencies"
* easier to extend/override downstream of the nixpkgs definitions
* probably other arguments ...

Additionally, we recently introduced nixos-init to allow for an interpreter-less nixos boot sequence, which already doesn't run any activation scripts. We would like to make this the default (together with the systemd initrd), but doing so requires getting rid of activation scripts.

I think the time has come to officially deprecate activation scripts, and to eventually remove the feature entirely.

For strategies to remove activation scripts, read this [wiki entry]( https://wiki.nixos.org/wiki/Replacing_activationScripts).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/475305
