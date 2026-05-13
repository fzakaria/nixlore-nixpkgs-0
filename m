From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-utils.buildVscode{,Marketplace}Extension: add drv arg `defaultConfig` for setting the default value of a extension config to a package's `meta.mainProgram` or arbitary value
Date: Wed, 13 May 2026 12:39:14 +0000
Message-ID: <514753.rc3234277947@nixpkgs.nixlore.dev>
In-Reply-To: <514753.rc3233290430@nixpkgs.nixlore.dev>
References: <514753@nixpkgs.nixlore.dev> <514753.rc3233290430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514753#discussion_r3234277947
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
> @@ -82,6 +84,34 @@ let
> [...]
> +          in
> +          if executableConfig == { } then
> +            original
> +          else
> +            original
> +            + ''
> +              cd "$out/$installPrefix"
> +              ${lib.getExe jq} -e '

After eb4a90e33f8fc0a2518f5088753c4e6addbfce4f there's 4 remaining usages of `lib.getExe`:
```
git grep -C3 -rP 'getExe (?!buildPackages)'
```
```
charliermarsh.ruff/default.nix-      echo "Update the package to the match the new path/behavior."
charliermarsh.ruff/default.nix-      exit 1
charliermarsh.ruff/default.nix-    }
charliermarsh.ruff/default.nix:    ln -sf ${lib.getExe ruff} "$out/$installPrefix/bundled/libs/bin/ruff"
charliermarsh.ruff/default.nix-  '';
charliermarsh.ruff/default.nix-
charliermarsh.ruff/default.nix-  passthru.updateScript = vscode-extension-update-script { };
--
kamadorueda.alejandra/default.nix-    cd "$out/$installPrefix"
kamadorueda.alejandra/default.nix-    ${lib.getExe buildPackages.jq} -e '
kamadorueda.alejandra/default.nix-      .contributes.configurationDefaults."alejandra.program" =
kamadorueda.alejandra/default.nix:        "${lib.getExe alejandra}"
kamadorueda.alejandra/default.nix-    ' package.json | ${lib.getExe' buildPackages.moreutils "sponge"} package.json
kamadorueda.alejandra/default.nix-  '';
kamadorueda.alejandra/default.nix-  meta = {
--
language-packs.nix-      };
language-packs.nix-      passthru.updateScript = lib.optionalAttrs (language == "fr") (
language-packs.nix-        writeShellScript "vscode-language-packs-update-script" ''
language-packs.nix:          ${lib.getExe vscode-extension-update} vscode-extensions.ms-ceintl.vscode-language-pack-fr --override-filename "pkgs/applications/editors/vscode/extensions/language-packs.nix"
language-packs.nix-          for lang in cs de es it ja ko pl pt-br qps-ploc ru tr zh-hans zh-hant; do
language-packs.nix:            ${lib.getExe nix-update} --version "skip" "vscode-extensions.ms-ceintl.vscode-language-pack-$lang" --override-filename "pkgs/applications/editors/vscode/extensions/language-packs.nix"
language-packs.nix-          done
language-packs.nix-        ''
language-packs.nix-      );
--
vscode-utils.nix-              # https://code.visualstudio.com/api/references/contribution-points
vscode-utils.nix-              ''
vscode-utils.nix-                .contributes."configuration.properties"."${executableConfigKey}"${extraJqExpr}.default = "${
vscode-utils.nix:                  if lib.isDerivation package then lib.getExe package else package
vscode-utils.nix-                }"
vscode-utils.nix-              ''
vscode-utils.nix-            ) executableConfig;
--
wgsl-analyzer.wgsl-analyzer/default.nix-
wgsl-analyzer.wgsl-analyzer/default.nix-  postPatch = ''
wgsl-analyzer.wgsl-analyzer/default.nix-    jq '(.contributes.configuration[] | select(.title == "server") | .properties."wgsl-analyzer.server.path".default) = $s' \
wgsl-analyzer.wgsl-analyzer/default.nix:      --arg s "${lib.getExe wgsl-analyzer}" \
wgsl-analyzer.wgsl-analyzer/default.nix-      package.json | sponge package.json
wgsl-analyzer.wgsl-analyzer/default.nix-  '';
wgsl-analyzer.wgsl-analyzer/default.nix-
```
I'm not sure should they get replacecd with ones in `buildPackages`.
