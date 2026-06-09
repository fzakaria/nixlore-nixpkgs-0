From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: migrate to by-name
Date: Tue, 09 Jun 2026 14:54:38 +0000
Message-ID: <529731.rc3381628876@nixpkgs.nixlore.dev>
In-Reply-To: <529731.rc3381333123@nixpkgs.nixlore.dev>
References: <529731@nixpkgs.nixlore.dev> <529731.rc3381333123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529731#discussion_r3381628876
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rm/rmlint/package.nix b/pkgs/by-name/rm/rmlint/package.nix
> @@ -15,23 +15,22 @@
> [...]
>    version = "2.10.2";
>  
>    src = fetchFromGitHub {
>      owner = "sahib";
>      repo = "rmlint";
> -    rev = "v${version}";
> -    sha256 = "sha256-pOo1YfeqHUU6xyBRFbcj2lX1MHJ+a5Hi31BMC1nYZGo=";
> +    rev = "v${finalAttrs.version}";

```
nix eval .#pyroscope
«derivation /nix/store/zh8r12fvagc8nxnwkdamni29nsglykd0-pyroscope-1.20.3.drv»

nano pkgs/by-name/py/pyroscope/package.nix # Change rev to tag

nix eval .#pyroscope
«derivation /nix/store/rgnx0vl888v9mlajjshcchk4fzsnbxv3-pyroscope-1.20.3.drv»
```
That was my idea too... haven't the faintest idea why.
