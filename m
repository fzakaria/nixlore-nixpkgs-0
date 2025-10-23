From: "erichelgeson" <erichelgeson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcs3: Add upstream patch for Qt 6.10+
Date: Thu, 23 Oct 2025 18:45:22 +0000
Message-ID: <454957.rc2456729126@nixpkgs.nixlore.dev>
In-Reply-To: <454957.rc2456111514@nixpkgs.nixlore.dev>
References: <454957@nixpkgs.nixlore.dev> <454957.rc2456111514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454957#discussion_r2456729126
X-GitHub-Login: erichelgeson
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

Looks like it's only fetchpatch2 that is affected by this - IMO fetchpatch2 should probably do this automatically for github urls instead of relying on people to remember. Regardless it's not using fetchpatch2.
