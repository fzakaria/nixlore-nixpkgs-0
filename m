From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] gnupg: 2.4.8 -> 2.4.9, update freepg patches
Date: Tue, 30 Dec 2025 22:15:55 +0000
Message-ID: <475065.rc2653997215@nixpkgs.nixlore.dev>
In-Reply-To: <475065.patch.88088f7841b1@nixpkgs.nixlore.dev>
References: <475065@nixpkgs.nixlore.dev> <475065.patch.88088f7841b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475065#discussion_r2653997215
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnupg/24.nix b/pkgs/tools/security/gnupg/24.nix
> @@ -103,6 +104,45 @@ stdenv.mkDerivation rec {
> [...]
> +
> +    # CVE-2025-68973: gpg.fail/memcpy (from upstream/master 115d138ba599328005c5321c0ef9f00355838ca9, cherry-picked to 2.4 branch)
> +    ./gpg.fail-memcpy-CVE-2025-68973-2.4--gpg-Fix-possible-memory-corruption-in-the-armor-pars.patch
> +    # gpg.fail/filename (upstream/master=ad0c6c33c3d6fe7ff7cc8c2e73d02ead5788e5b3, cherry picked to 2.4.8 tag)
> +    ./gpg.fail-filename-2.4.8--gpg-Do-not-use-a-default-when-asking-for-another-out.patch
> +
> +    # gpg.fail/sha1
> +    (fetchpatch {

sha1 and detached appear to be covered in the changelog
