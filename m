From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages: don't set `preBuild` or `patches` to null
Date: Sun, 19 Oct 2025 03:51:34 +0000
Message-ID: <452898.rc2442744434@nixpkgs.nixlore.dev>
In-Reply-To: <452898.rc2441795692@nixpkgs.nixlore.dev>
References: <452898@nixpkgs.nixlore.dev> <452898.rc2441795692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452898#discussion_r2442744434
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix

> that's what https://nix.dev/manual/nix/2.18/language/derivations#derivations says happens

This documentation and the actual behavior may seem contradict.  But they are actually not.  This link documents `builtins.derivation`.  Note that we almost always use `stdenv.mkDerivation` or its wrappers in Nixpkgs.  `stdenv.mkDerivation` itself is a wrapper of `builtins.derivation` and it uses `__ignoreNulls = true` to control the `null` behavior.
