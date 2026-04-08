From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk26: init at 26-ga
Date: Wed, 08 Apr 2026 09:14:25 +0000
Message-ID: <506259.rc3050341224@nixpkgs.nixlore.dev>
In-Reply-To: <506259.patch.1f7498329c67@nixpkgs.nixlore.dev>
References: <506259@nixpkgs.nixlore.dev> <506259.patch.1f7498329c67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506259#discussion_r3050341224
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
> @@ -495,6 +501,12 @@ stdenv.mkDerivation (finalAttrs: {
>        --replace-fail "uabs" "g_uabs"
>    '';
>  
> +  # OpenJDK build requires SHELL to be set in the process ENV.
> +  # Setting it only as a make VAR is not sufficient.
> +  buildPhase = lib.optionalString atLeast26 ''

This will set an empty buildPhase for other versions. I would recommend:

```
  preBuild = lib.optionalString atLeast26 ''
    export SHELL="${stdenv.shell}"
  '';
```
