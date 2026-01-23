From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pdfding: init
Date: Fri, 23 Jan 2026 09:09:34 +0000
Message-ID: <481927.rc2720343594@nixpkgs.nixlore.dev>
In-Reply-To: <481927.patch.364039cf2804@nixpkgs.nixlore.dev>
References: <481927@nixpkgs.nixlore.dev> <481927.patch.364039cf2804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481927#discussion_r2720343594
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pdfding.nix b/nixos/modules/services/web-apps/pdfding.nix
> @@ -0,0 +1,484 @@
> [...]
> +      in
> +      lib.mkMerge [
> +        [ pdfding-manage ]
> +        (lib.mkIf cfg.installTestHelpers [
> +          consume-immediate
> +          backup-immediate
> +        ])
> +      ];

DRY

```suggestion
    environment.systemPackages =
      let
        genWrapper =
          name: cmd:
          pkgs.writeShellScriptBin name ''
            set -eou pipefail
            set -a
            ${lib.toShellVars cfg.extraEnvironment}
            ${lib.concatMapStringsSep "\n" (f: "source ${f}") cfg.envFiles}
            set +a
            ${loadCreds}
            sudo=exec
            if [[ "$USER" != ${cfg.user} ]]; then
              sudo='${config.security.wrapperDir}/sudo -E -u ${cfg.user}'
            fi
            ${cmd}
          '';

        commands.pdfding-manage = ''
          $sudo ${lib.getExe cfg.package} "$@"
        '';
        commands.consume-immediate = ''
          echo "from pdf.tasks import consume_function; consume_function(True)" | \
            $sudo ${lib.getExe cfg.package} shell
        '';
        commands.backup-immediate = ''
          echo "from backup.tasks import backup_function; backup_function()" | \
            $sudo ${lib.getExe cfg.package} shell
        '';

        packages = lib.genAttrs (lib.attrNames commands) (name: genWrapper name commands.${name});
      in
      lib.mkMerge [
        [
          packages.pdfding-manage
        ]
        (lib.mkIf cfg.installTestHelpers [
          packages.consume-immediate
          packages.backup-immediate
        ])
      ];
```
