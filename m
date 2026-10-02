From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] q2repro: init at 0-unstable-2026-09-27
Date: Fri, 02 Oct 2026 10:50:38 +0000
Message-ID: <523993.rc4165043294@nixpkgs.nixlore.dev>
In-Reply-To: <523993.rc4165031834@nixpkgs.nixlore.dev>
References: <523993@nixpkgs.nixlore.dev> <523993.rc4165031834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523993#discussion_r4165043294
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/q2/q2repro/package.nix b/pkgs/by-name/q2/q2repro/package.nix
> @@ -0,0 +1,168 @@
> [...]
> +          --prefix ${ldLibraryPathEnvName} : "${lib.makeLibraryPath finalAttrs.buildInputs}"
> +      done
> +
> +      install -D ${finalAttrs.src}/src/unix/res/q2pro.xpm $out/share/icons/hicolor/32x32/apps/q2repro.xpm
> +    '';
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";

Since it already tries `--version` and then `--help` by default, we can drop this line. See https://ryantm.github.io/nixpkgs/hooks/versionCheckHook/
