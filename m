From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] networkmanager: 1.56.0 -> 1.58.0
Date: Mon, 03 Aug 2026 00:16:23 +0000
Message-ID: <548280.rc3700685119@nixpkgs.nixlore.dev>
In-Reply-To: <548280.patch.a61e0179cbd3@nixpkgs.nixlore.dev>
References: <548280@nixpkgs.nixlore.dev> <548280.patch.a61e0179cbd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548280#discussion_r3700685119
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/networkmanager/package.nix b/pkgs/by-name/ne/networkmanager/package.nix
> @@ -103,6 +110,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      # Features
>      # Allow using iwd when configured to do so
> +    (lib.mesonBool "clat" (lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform)) # fails to find UAPI headers
>      "-Diwd=true"

The `iwd` comment dates back to #60060 and belongs to `"-Diwd=true"` not to the newly inserted `"clat"`.

Move the comment or remove it. Personally, I don't think the comment holds much value.
