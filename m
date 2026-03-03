From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mindustry:_154.3_=E2=86=92_155.4?=
Date: Tue, 03 Mar 2026 15:50:52 +0000
Message-ID: <492374.rc2879069964@nixpkgs.nixlore.dev>
In-Reply-To: <492374.rc2838682015@nixpkgs.nixlore.dev>
References: <492374@nixpkgs.nixlore.dev> <492374.rc2838682015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492374#discussion_r2879069964
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mindustry/package.nix b/pkgs/by-name/mi/mindustry/package.nix
> @@ -92,17 +92,17 @@ stdenv.mkDerivation {
> [...]
>      rm -r Arc/natives/natives-*/libs/*
>      rm -r Arc/backends/backend-*/libs/*
>  
>      cd Mindustry
>  
> +    # Fix duplicate class entries in arc-core jar with newer Gradle
> +    substituteInPlace ../Arc/arc-core/build.gradle \
> +      --replace-fail 'jar{' 'jar{ duplicatesStrategy = DuplicatesStrategy.EXCLUDE'

So we want to go with the change or keep the patch in this PR? I am confused.
