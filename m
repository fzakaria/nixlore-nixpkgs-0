From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vscode-extensions.ocamlpro.superbol: init at 1.0.0
Date: Mon, 17 Aug 2026 13:16:44 +0000
Message-ID: <553241.rc3796674930@nixpkgs.nixlore.dev>
In-Reply-To: <553241.rc3796341325@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev> <553241.rc3796341325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241#discussion_r3796674930
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/autofonce/default.nix b/pkgs/development/ocaml-modules/autofonce/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  ez_cmdliner,
> +  ansiterminal,
> +  crunch,
> +  toml,
> +}:
> +
> +let
> +  packages = [

Yeah, I had the idea to do that, just wasn't sure I can with both proper formatting and without rebuilding everything in ocamlPackages. Main problem was a single in the installPhase got rather long, e.g.:
```nix
        installPhase =
          args.installPhase or ''
            runHook preInstall
            dune install --prefix $out --libdir $OCAMLFIND_DESTDIR ${lib.concatStringsSep " " dunePackages} \
             ${
               if lib.versionAtLeast Dune.version "2.9" then
                 "--docdir $out/share/doc --mandir $out/share/man"
               else
                 ""
             }
            runHook postInstall
          '';

```
If you're happy with that I can quickly add it!
