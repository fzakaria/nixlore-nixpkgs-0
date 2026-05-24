From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tfenv: fix darwin `ggrep` lookup and writable config dir
Date: Sun, 24 May 2026 20:11:31 +0000
Message-ID: <521878.rc3295238290@nixpkgs.nixlore.dev>
In-Reply-To: <521878.patch.f412499a6259@nixpkgs.nixlore.dev>
References: <521878@nixpkgs.nixlore.dev> <521878.patch.f412499a6259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521878#discussion_r3295238290
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tf/tfenv/package.nix b/pkgs/by-name/tf/tfenv/package.nix
> @@ -43,26 +57,26 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>    '';
>  
>    postFixup = ''
> +    mkdir -p $out/share/tfenv/bin-extra
> +    ln -s ${gnugrep}/bin/grep $out/share/tfenv/bin-extra/ggrep

```suggestion
    ln -s ${lib.getExe gnugrep} $out/share/tfenv/bin-extra/ggrep
```
nit
