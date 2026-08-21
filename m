From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vscode-extensions.ocamlpro.superbol: init at 1.0.0
Date: Fri, 21 Aug 2026 13:13:00 +0000
Message-ID: <553241.rc3830452096@nixpkgs.nixlore.dev>
In-Reply-To: <553241.rc3829195571@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev> <553241.rc3829195571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241#discussion_r3830452096
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/superbol-studio-oss/default.nix b/pkgs/development/ocaml-modules/superbol-studio-oss/default.nix
> @@ -0,0 +1,196 @@
> [...]
> +      sed -i '/AT_SETUP(\[OPEN OUTPUT COMMIT \/ ROLLBACK\])/a \
> +               AT_SKIP_IF(\[true\])' tests/testsuite.src/run_file.at
> +    '';
> +    installFlags = [ "localedir=$out/share/locale" ];
> +
> +    # Requires a full autoreconf run, but this doesn't work on macos
> +    # Somehow causes segmentation faults when running the tests
> +    meta.broken = stdenv.hostPlatform.isDarwin;

Argh, yes, definitely needs to be disabled on the override. Might be better to set `dontVersionCheck = true` instead though, in case we add more `nativeInstallCheckInputs` in the future.
