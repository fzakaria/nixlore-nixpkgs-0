From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speechd: respect config and fix /bin/bash not found
Date: Sat, 29 Nov 2025 11:24:12 +0000
Message-ID: <466233.rc2572967661@nixpkgs.nixlore.dev>
In-Reply-To: <466233.patch.a9bb02ff5009@nixpkgs.nixlore.dev>
References: <466233@nixpkgs.nixlore.dev> <466233.patch.a9bb02ff5009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466233#discussion_r2572967661
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speechd/package.nix b/pkgs/by-name/sp/speechd/package.nix
> @@ -127,8 +129,13 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    postPatch = lib.optionalString withPico ''
>      substituteInPlace src/modules/pico.c --replace "/usr/share/pico/lang" "${svox}/share/pico/lang"
> +    substituteInPlace src/modules/generic.c --replace-fail "/bin/bash" "${runtimeShell}"
>    '';
>  
> +  installFlags = [
> +    "sysconfdir=$(out)/etc"

```suggestion
    "sysconfdir=${placeholder "out"}/etc"
```
