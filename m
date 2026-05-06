From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Wed, 06 May 2026 20:48:29 +0000
Message-ID: <514876.rc3197405585@nixpkgs.nixlore.dev>
In-Reply-To: <514876.patch.aa65d6f3cb27@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.patch.aa65d6f3cb27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3197405585
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/topcom/package.nix b/pkgs/by-name/to/topcom/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  gmpxx,
> +  libtool,
> +
> +  programPrefix ? "topcom-",
> +}:
> +let
> +  version = "1.1.2";
> +  versionUrl = builtins.replaceStrings [ "." "c" ] [ "_" "_gamma" ] "${version}";

```suggestion
  versionUrl = builtins.replaceStrings [ "." ] [ "_" ] version;
```
I no longer see `1.2.0c` advertised on the website (still accessible to download though) but there is `1.2.0e` at https://www.wm.uni-bayreuth.de/de/team/rambau_joerg/TOPCOM-Downloads/TOPCOM-1_2_0_eta.tgz.

I think if users want to use such a version they ought to override the source themselves.
