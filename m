From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: build with --enable-default-pie configure option
Date: Wed, 10 Sep 2025 17:43:26 +0000
Message-ID: <439314.rc2337484843@nixpkgs.nixlore.dev>
In-Reply-To: <439314.patch.ccc56d1a79ff@nixpkgs.nixlore.dev>
References: <439314@nixpkgs.nixlore.dev> <439314.patch.ccc56d1a79ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439314#discussion_r2337484843
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
> @@ -19,6 +19,7 @@
>    cargo,
>    staticCompiler ? false,
>    enableShared ? stdenv.targetPlatform.hasSharedLibraries,
> +  enableDefaultPie ? stdenv.targetPlatform.hasSharedLibraries,

Flagging this on for static targets doesn't get automatic `static-pie`. The stdenv still works. Unsure if that means we should default on without `hasSharedLibraries`.

`static-pie` would still need a hardening flag and wrapper support. The "pie" hardening flag doesn't try to support static-pie currently.
