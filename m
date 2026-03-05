From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: handle missing release version in dependencies
Date: Thu, 05 Mar 2026 19:14:30 +0000
Message-ID: <471661.rc2891735698@nixpkgs.nixlore.dev>
In-Reply-To: <471661.patch.96e5bca0128b@nixpkgs.nixlore.dev>
References: <471661@nixpkgs.nixlore.dev> <471661.patch.96e5bca0128b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471661#discussion_r2891735698
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/fetch-deps.nix b/pkgs/development/tools/build-managers/gradle/fetch-deps.nix
> @@ -235,15 +235,17 @@ let
> [...]
>                        <groupId>${groupId}</groupId>
>                        <artifactId>${artifactId}</artifactId>
>                        <versioning>
>                          <latest>${latestVer}</latest>
> -                        <release>${releaseVer}</release>
> +                  ''
> +                  + lib.optionalString (releaseVer != null) "    <release>${releaseVer}</release>"
> +                  + ''

```suggestion
                    ${lib.optionalString (releaseVer != null) "    <release>${releaseVer}</release>"}
```
Sorry for not suggesting this earlier, but I think having a single multiline string like this and interpolating the conditional inside will produce "better" looking output.

This is because Nix strips the minimum common indentation from all lines in a multiline string; so splitting into separate multiline strings at a deeply nested level means each fragment gets its indentation stripped independently, producing misaligned output.

Apart from this, the changes look good to me.
