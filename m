From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waypaper-engine: 3.1.1 -> 3.3.0
Date: Mon, 19 Oct 2026 05:39:02 +0000
Message-ID: <575821.rc4310651549@nixpkgs.nixlore.dev>
In-Reply-To: <575821.rc4310594438@nixpkgs.nixlore.dev>
References: <575821@nixpkgs.nixlore.dev> <575821.rc4310594438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575821#discussion_r4310651549
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waypaper-engine/package.nix b/pkgs/by-name/wa/waypaper-engine/package.nix

For [fixed-output-derivations](https://nix.dev/manual/nix/2.34/glossary#gloss-fixed-output-derivation) if you don't change the `hash` - if it already exists in your system's nix store or available from a substituter (eg. cache.nixos.org) then nix doesn't bother verifying its output hash is up-to-date.

In this case, a fod with hash `"sha256-MnxxHJ6ff13N2ABqr/29uTxBbgmm1hySROVCwXEYCc0="` existed on your system, so the changed `version` didn't cause a hash mismatch (and the fod also existed on cache.nixos.org, so it got substituted on nixpkgs-review-gha gha runner).

You can set `hash = "";` i.e to an empty string and build the derivation again and you will find nix outputs an error with a hash that is different. (You should do this for all fixed output hashes in a package definition when you bump a version, which is what people do in `passthru.updateScript`)
