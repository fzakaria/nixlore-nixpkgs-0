From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Thu, 07 May 2026 15:20:32 +0000
Message-ID: <514876.rc3202606544@nixpkgs.nixlore.dev>
In-Reply-To: <514876.patch.aa65d6f3cb27@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.patch.aa65d6f3cb27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3202606544
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/topcom/package.nix b/pkgs/by-name/to/topcom/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +}:
> +let
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "topcom";
> +  version = "1.1.2";
> +
> +  versionUrl = builtins.replaceStrings [ "." "c" ] [ "_" "_gamma" ] "${finalAttrs.version}";

```suggestion
  versionUrl = builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version;
```
Is there a reason to special case version strings ending in `c`? I no long see `1.2.0c` advertised on the website but there is `1.2.0e` which maps to `1_2_0_eta`.
