From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mindustry:_154.3_=E2=86=92_155.4?=
Date: Mon, 23 Feb 2026 08:40:52 +0000
Message-ID: <492374.rc2839641008@nixpkgs.nixlore.dev>
In-Reply-To: <492374.rc2838682015@nixpkgs.nixlore.dev>
References: <492374@nixpkgs.nixlore.dev> <492374.rc2838682015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492374#discussion_r2839641008
X-GitHub-Login: jaredmontoya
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

From the head of #488275:
> If someone wants to see the alternative solutions, read the last 3 commits on my `update-mindustry-154.3` branch.

On that branch there is a commit 843ace3c3dc5b301c49611f83f85144c3ce304d4 that includes this solution but like I said I didn't go with it because it addressed the symptom instead of looking for the root cause of the problem.
The reasoning being that maybe the actual solution can be upstreamed at some point in the future.
