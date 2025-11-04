From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle: pass through wrapper override arguments to unwrapped Gradle
Date: Tue, 04 Nov 2025 04:17:26 +0000
Message-ID: <457911.rc2488594280@nixpkgs.nixlore.dev>
In-Reply-To: <457911.patch.2788f37f6476@nixpkgs.nixlore.dev>
References: <457911@nixpkgs.nixlore.dev> <457911.patch.2788f37f6476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457911#discussion_r2488594280
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -16,81 +16,79 @@ let
>        symlinkJoin,
>        concatTextFile,
>        makeSetupHook,
> -
> +      gradle-unwrapped,
>        runCommand,
> -    }:
> -    this-gradle-unwrapped:

This was a strange pattern - callPackage (fn: fn: makeOverridable (fn: ...)). Flatten it out.
