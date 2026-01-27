From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprshutdown: init at 0-unstable-2026-01-11
Date: Tue, 27 Jan 2026 17:50:15 +0000
Message-ID: <471442.rc2733175111@nixpkgs.nixlore.dev>
In-Reply-To: <471442.patch.daf2f4b9b885@nixpkgs.nixlore.dev>
References: <471442@nixpkgs.nixlore.dev> <471442.patch.daf2f4b9b885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471442#discussion_r2733175111
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprshutdown/package.nix b/pkgs/by-name/hy/hyprshutdown/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    libdrm
> +    aquamarine
> +    hyprgraphics
> +    cairo
> +    (glaze.override { enableSSL = false; })
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };

We could add `versionCheckHook` if it had a `--version` flag, a similar sanity check can be achieved by testing for `--help` being successful:
```suggestion
  passthru = {
    tests.help = testers.runCommand {
      name = "${finalAttrs.pname}-help-test";
      nativeBuildInputs = [ finalAttrs.finalPackage ];
      script = ''
        ${finalAttrs.meta.mainProgram} --help && touch $out
      '';
    };
    updateScript = nix-update-script { };
  };
```
(I just noticed `--help` also prints the version which is 0.1.0, which wouldn't work with the unstable release + `versionCheckHook`.)
