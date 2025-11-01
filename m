From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hmcl: build from source; refactor; 3.6.18 -> 3.7.6; enable on darwin
Date: Sat, 01 Nov 2025 13:31:39 +0000
Message-ID: <457286.rc2483725487@nixpkgs.nixlore.dev>
In-Reply-To: <457286.patch.7304096067d1@nixpkgs.nixlore.dev>
References: <457286@nixpkgs.nixlore.dev> <457286.patch.7304096067d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457286#discussion_r2483725487
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hm/hmcl/package.nix b/pkgs/by-name/hm/hmcl/package.nix
> @@ -1,51 +1,96 @@
> [...]
>  
> -  dontUnpack = true;
> +  postPatch = ''
> +    substituteInPlace HMCL/build.gradle.kts \
> +      --replace-fail 'dependsOn(createPropertiesFile)' "" \
> +      --replace-fail '$versionRoot.SNAPSHOT' '${finalAttrs.version}'
> +    # Credentials
> +    unzip -j ${finalAttrs.passthru.jar} assets/hmcl.properties -d HMCL/build/

The maintainer have indicated their unwillingness to share their MS OauthID and related credentials with downstream (we nixpkgs). We need to address this issue.
