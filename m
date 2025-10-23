From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcs3: Add upstream patch for Qt 6.10+
Date: Thu, 23 Oct 2025 17:03:34 +0000
Message-ID: <454957.rc2456111514@nixpkgs.nixlore.dev>
In-Reply-To: <454957.patch.75c9e6694415@nixpkgs.nixlore.dev>
References: <454957@nixpkgs.nixlore.dev> <454957.patch.75c9e6694415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454957#discussion_r2456111514
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpcs3/package.nix b/pkgs/by-name/rp/rpcs3/package.nix
> @@ -148,6 +149,14 @@ stdenv.mkDerivation (finalAttrs: {
>      qtwayland
>    ];
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "fix-build-qt-6.10.patch";
> +      url = "https://github.com/RPCS3/rpcs3/commit/038ee090b731bf63917371a3586c2f7d7cf4e585.patch";

You probably want to add `?full_index=1` to the end of this URL, which will avoid the problem where the upstream patch changes because the git commit hash needs to be longer to be unambiguous. This will also require updating the patch hash.
