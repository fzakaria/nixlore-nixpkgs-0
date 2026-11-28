From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-utils.buildVscode{,Marketplace}Extension: add drv arg `defaultConfig` for setting the default value of a extension config to a package's `meta.mainProgram` or arbitary value
Date: Sat, 28 Nov 2026 00:33:14 +0000
Message-ID: <514753.rc4724657676@nixpkgs.nixlore.dev>
In-Reply-To: <514753.rc4710379955@nixpkgs.nixlore.dev>
References: <514753@nixpkgs.nixlore.dev> <514753.rc4710379955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514753#discussion_r4724657676
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
> @@ -34,6 +34,7 @@ let
>          vscodeExtPublisher,
>          vscodeExtName,
>          vscodeExtUniqueId,
> +        executableConfig ? { },

Remaining usages of `jq` on commit 21d70b3acd6b7a21a828b0b54cf7f20ebc2bbe2b are
```sh
$ git grep -rF 'jq ' pkgs/applications/editors/vscode/extensions
_maintainers/update-bin-srcs-lib.sh:  1>&2 printf "$ cat %q | jq '%s'\n" "$jsonStorePath" "$jqQuery"
_maintainers/update-bin-srcs-lib.sh:  cat "$jsonStorePath" | jq "$jqQuery"
_maintainers/update-bin-srcs-lib.sh:  url="$(echo "$rtDepJsonObject" | jq -j '.[].urls[0]')"
_maintainers/update-bin-srcs-lib.sh:    echo "$rtDepJsonObject" | jq --arg sha256 "$sha256" '.[].sha256 = $sha256'
_maintainers/update-bin-srcs-lib.sh:  done < <(cat - | jq  -c '.')
_maintainers/update-bin-srcs-lib.sh:  cat - | jq --slurp '. | add'
betterthantomorrow.calva/default.nix:    jq '.contributes.configuration[0].properties."calva.clojureLspPath".default = "${clojure-lsp}/bin/clojure-lsp"' package.json | sponge package.json
gruntfuggly.todo-tree/default.nix:    jq '(.contributes.configuration[] | select(.title == "%todo-tree.configuration.regex%") | .properties."todo-tree.ripgrep.ripgrep".default) = $s' \
ms-dotnettools.csharp/default.nix:        for file in $(jq -r '.runtimeDependencies | map(select(.binaries != null) | .installPath + "/" + .binaries[]) | sort | unique | map(sub("/\\./"; "/")) | .[]' < "$out"/share/vscode/extensions/ms-dot>
ms-toolsai.jupyter/default.nix:    jq "$(print_jq_query)" ./package.json | sponge ./package.json
ms-vscode.cpptools/default.nix:      jq --slurpfile actEvts ${./package-activation-events.json} '(.activationEvents) = $actEvts[0]' | \
ms-vscode.cpptools/default.nix:      jq '(.contributes.debuggers[].configurationAttributes | .attach , .launch | .properties.miDebuggerPath | select(. != null) | select(.default == "/usr/bin/gdb") | .default) = "${gdbDefaultsTo}"' > \
ms-vscode.cpptools/update_helper.sh:#! nix-shell -p coreutils -p jq -p unzip -i bash
ms-vscode.cpptools/update_helper.sh:  local urlRaw=$(cat "$extPackageJSONStorePath" | jq -r --arg desc "$depDesc" '.runtimeDependencies[] | select(.description == $desc) | .url')
rust-lang.rust-analyzer/default.nix:      jq '
rust-lang.rust-analyzer/default.nix:    jq '(.contributes.configuration[] | select(.title == "Server") | .properties."rust-analyzer.server.path".default) = $s' \
rust-lang.rust-analyzer/update.sh:#!nix-shell -i bash -p curl jq libarchive
rust-lang.rust-analyzer/update.sh:    jq 'map(select(.prerelease | not)) | .[0].tag_name' --raw-output
rust-lang.rust-analyzer/update.sh:req_vscode_ver="$(jq '.engines.vscode' "$node_src/package.json" --raw-output)"
rust-lang.rust-analyzer/update.sh:    jq --raw-output '.version')
updateSettings.nix:      echo $oldSettings' ${builtins.toJSON settings}' | ${jq}/bin/jq -s add > ${vscodeSettingsFile}
update_installed_exts.sh:#! nix-shell -i bash -p cacert curl jq unzip
update_installed_exts.sh:    VER=$(jq -r '.version' <(unzip -qc "$EXTTMP/$N.zip" "extension/package.json"))
vadimcn.vscode-lldb/update.sh:        jq 'map(select(.prerelease | not)) | .[0].tag_name' --raw-output |
vadimcn.vscode-lldb/update.sh:srcHash=$(nix-prefetch-github vadimcn codelldb --rev "v$version" | jq --raw-output .hash)
wgsl-analyzer.wgsl-analyzer/default.nix:    jq '(.contributes.configuration[] | select(.title == "server") | .properties."wgsl-analyzer.server.path".default) = $s' \
```
Some of them may use the now renamed `defaultConfig."configKey"`.
