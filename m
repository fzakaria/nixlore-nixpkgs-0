From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages: don't set `preBuild` or `patches` to null
Date: Sat, 18 Oct 2025 09:54:51 +0000
Message-ID: <452898.rc2441968771@nixpkgs.nixlore.dev>
In-Reply-To: <452898.rc2441786862@nixpkgs.nixlore.dev>
References: <452898@nixpkgs.nixlore.dev> <452898.rc2441786862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452898#discussion_r2441968771
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix

The elpa-common-overrides.nix one looked straightforward enough I've squashed it into the existing commit (single affected package, same attributes). (I don't know nixpkgs preferences around squashing, please let me know if I'm squashing too much or not enough).

lib-override-helper.nix is a little more interesting: they're in helpers so this potentially changes more packages (and they're different attributes). But it looks like they're not *actually* changing evaluation: see reasoning in the new commit.
