From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: handle missing release version in dependencies
Date: Sun, 08 Feb 2026 12:33:46 +0000
Message-ID: <471661.rc2779217646@nixpkgs.nixlore.dev>
In-Reply-To: <471661.patch.96e5bca0128b@nixpkgs.nixlore.dev>
References: <471661@nixpkgs.nixlore.dev> <471661.patch.96e5bca0128b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471661#discussion_r2779217646
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/fetch-deps.nix b/pkgs/development/tools/build-managers/gradle/fetch-deps.nix
> @@ -235,15 +235,19 @@ let
> [...]
>                        <groupId>${groupId}</groupId>
>                        <artifactId>${artifactId}</artifactId>
>                        <versioning>
>                          <latest>${latestVer}</latest>
> -                        <release>${releaseVer}</release>
> +                  ''
> +                  + lib.optionalString (releaseVer != null) ''
> +                    <release>${releaseVer}</release>

```suggestion
                        <release>${releaseVer}</release>
```
