From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multi-scrobbler: init at 0.15.0
Date: Tue, 02 Jun 2026 20:07:33 +0000
Message-ID: <519119.c4606596221@nixpkgs.nixlore.dev>
In-Reply-To: <519119@nixpkgs.nixlore.dev>
References: <519119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519119#issuecomment-4606596221
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FoxxMD If there's something that could be done in the form of an env var or similar to remove the below block (through the build pipeline interfacing with it) that would also be excellent, but I don't know what you would prefer. Strictly bonus points.

```shell
    # We need to declare this explictly or it will fallback to modifying its store location
    makeWrapper "${nodejs_24}/bin/node" "$out/bin/${finalAttrs.pname}" \
      --add-flags "$pkgDir/node_modules/tsx/dist/cli.mjs" \
      --add-flags "$pkgDir/src/backend/index.ts" \
      --set NODE_ENV production \
      --run 'export CONFIG_DIR="''${CONFIG_DIR:-''${HOME}/.config/${finalAttrs.pname}}"' \
      --run 'mkdir -p "$CONFIG_DIR"' \
      --chdir "$pkgDir"
```
