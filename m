From: "dmitmel" <dmitmel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-langservers-extracted: extract directly from vscodium
Date: Tue, 16 Jun 2026 00:50:18 +0000
Message-ID: <531798.c4713838128@nixpkgs.nixlore.dev>
In-Reply-To: <531798@nixpkgs.nixlore.dev>
References: <531798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531798#issuecomment-4713838128
X-GitHub-Login: dmitmel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here is what I came up with to get rid of the upstream vscode-langservers-extracted completely:
```nix
{
  lib,
  stdenvNoCC,
  vscodium,
  vscode-extensions,
  nodejs-slim,
  makeWrapper,
}:

stdenvNoCC.mkDerivation {
  pname = "vscode-langservers-extracted";
  version = vscodium.version;

  src = vscodium.src;
  sourceRoot = ".";

  nativeBuildInputs = [ makeWrapper ];

  buildPhase = ''
    mkdir -p "$out/bin" "$out/lib/node_modules"

    resources="${
      if stdenvNoCC.hostPlatform.isDarwin then "VSCodium.app/Contents/Resources" else "resources"
    }"
    extensions="$resources/app/extensions"

    cp -r "$extensions/node_modules/typescript" "$out/lib/node_modules"

    for server in css html json; do
      lib="$out/lib/node_modules/vscode-$server-language-server"
      bin="$out/bin/vscode-$server-language-server"
      cp -r "$extensions/$server-language-features/server/dist/node" "$lib"
      makeWrapper "${lib.getExe nodejs-slim}" "$bin" --add-flags "$lib/''${server}ServerMain.js"
    done

    lib="$out/lib/node_modules/vscode-eslint-language-server"
    bin="$out/bin/vscode-eslint-language-server"
    cp -r "${vscode-extensions.dbaeumer.vscode-eslint}/share/vscode/extensions/dbaeumer.vscode-eslint/server/out" "$lib"
    makeWrapper "${lib.getExe nodejs-slim}" "$bin" --add-flags "$lib/eslintServer.js"
  '';

  meta = {
    description = "HTML/CSS/JSON/ESLint language servers extracted from vscode";
    license = vscodium.meta.license;
    maintainers = with lib.maintainers; [ lord-valen ];
  };
}
```
