From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldb_22: fix install
Date: Wed, 25 Feb 2026 10:56:56 +0000
Message-ID: <493774.rc2852318558@nixpkgs.nixlore.dev>
In-Reply-To: <493774.patch.034613e2bbbd@nixpkgs.nixlore.dev>
References: <493774@nixpkgs.nixlore.dev> <493774.patch.034613e2bbbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493774#discussion_r2852318558
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/lldb/default.nix b/pkgs/development/compilers/llvm/common/lldb/default.nix
> @@ -156,15 +156,24 @@ stdenv.mkDerivation (
> [...]
> -      mkdir -p $out/share/vscode/extensions/llvm-org.${vscodeExt.name}-${vscodeExt.version}/bin
> -      ln -s $out/bin/*${vscodeExt.name} $out/share/vscode/extensions/llvm-org.${vscodeExt.name}-${vscodeExt.version}/bin
> -    '';
> +    postInstall =
> +      let
> +        # Needed after https://github.com/llvm/llvm-project/commit/5f0f0fcd62227fb864203acc1a57e3ebf7a254a3
> +        packageJsonPath =
> +          if (lib.versionAtLeast release_version "22") then

[nit]

```suggestion
          if lib.versionAtLeast release_version "22" then
```
