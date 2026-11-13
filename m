From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] partclone: modernise
Date: Fri, 13 Nov 2026 15:19:57 +0000
Message-ID: <587614.rc4565118193@nixpkgs.nixlore.dev>
In-Reply-To: <587614.patch.563fee7e3757@nixpkgs.nixlore.dev>
References: <587614@nixpkgs.nixlore.dev> <587614.patch.563fee7e3757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587614#discussion_r4565118193
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/partclone/package.nix b/pkgs/by-name/pa/partclone/package.nix
> @@ -77,6 +85,13 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    enableParallelBuilding = true;
>  
> +  # partclone has many executables, however testing one should be enough
> +  env.versionCheckProgram = "${placeholder "out"}/bin/partclone.chkimg";

```suggestion
  versionCheckProgram = "${placeholder "out"}/bin/partclone.chkimg";
```
is preferred https://github.com/NixOS/nixpkgs/blob/master/doc/hooks/versionCheckHook.section.md
