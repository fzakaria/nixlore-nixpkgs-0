From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: 0.55.0 -> 0.56.0
Date: Tue, 23 Jun 2026 17:39:09 +0000
Message-ID: <527736.rc3461736133@nixpkgs.nixlore.dev>
In-Reply-To: <527736.patch.11314c2a0ff6@nixpkgs.nixlore.dev>
References: <527736@nixpkgs.nixlore.dev> <527736.patch.11314c2a0ff6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527736#discussion_r3461736133
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vector/package.nix b/pkgs/by-name/ve/vector/package.nix
> @@ -75,7 +75,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>      # needed for internal protobuf c wrapper library
>      PROTOC = "${protobuf}/bin/protoc";
> -    PROTOC_INCLUDE = "${protobuf}/include";

this include was overriding a dependency build breaking compilation. Seems safe to remove based on build/tests.
