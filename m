From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mayo: init at 0.9.0
Date: Fri, 12 Sep 2025 05:00:08 +0000
Message-ID: <442185.rc2342966826@nixpkgs.nixlore.dev>
In-Reply-To: <442185.patch.d6686eb7c4b7@nixpkgs.nixlore.dev>
References: <442185@nixpkgs.nixlore.dev> <442185.patch.d6686eb7c4b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442185#discussion_r2342966826
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mayo/package.nix b/pkgs/by-name/ma/mayo/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "fougue";
> +    repo = "mayo";
> +    rev = "v${version}";
> +    hash = "sha256-A2ODbbOyoWIhKOWGzSQS2gUF8kpWlN8hN8CdeumAUps=";
> +  };
> +
> +  cmakeFlags = extraCmakeFlags ++ lib.optional withAssimp "-DMayo_BuildPluginAssimp=ON";

```suggestion
  cmakeFlags = [
    (lib.cmakeOptionType "string" "Mayo_VersionMajor" (lib.versions.major finalAttrs.version))
    (lib.cmakeOptionType "string" "Mayo_VersionMinor" (lib.versions.minor finalAttrs.version))
    (lib.cmakeOptionType "string" "Mayo_VersionPatch" (lib.versions.patch finalAttrs.version))
    (lib.cmakeBool "Mayo_BuildTests" finalAttrs.doCheck)
  ]
  ++ lib.optional withAssimp "-DMayo_BuildPluginAssimp=ON";
```
