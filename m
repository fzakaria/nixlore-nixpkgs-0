From: "mootfrost" <mootfrost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ramus: init at 2.0.2
Date: Thu, 19 Mar 2026 13:53:01 +0000
Message-ID: <500972.rc2960209023@nixpkgs.nixlore.dev>
In-Reply-To: <500972.rc2959721381@nixpkgs.nixlore.dev>
References: <500972@nixpkgs.nixlore.dev> <500972.rc2959721381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500972#discussion_r2960209023
X-GitHub-Login: mootfrost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ramus/package.nix b/pkgs/by-name/ra/ramus/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +      sed -i "/^dependencies {/,/^}/d" build.gradle
> +      sed -i "/^izpack {/,/^}/d" build.gradle
> +      sed -i "s|org.dockingframes:docking-frames-common:1.1.2-SNAPSHOT|org.dockingframes:docking-frames-common:1.1.1|g" \
> +        gui-framework-core/build.gradle
> +      sed -i "/    maven {/{N;N;/freehep/d}" client/build.gradle
> +      sed -i "s/sourceCompatibility = 1\.6/sourceCompatibility = 8/" build.gradle
> +      sed -i "s/targetCompatibility = 1\.6/targetCompatibility = 8/" build.gradle
> +      runHook postPatch

Moved patching with sed to postPatch
