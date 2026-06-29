From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: 2025.12.6 -> 2026.5.3
Date: Mon, 29 Jun 2026 09:24:11 +0000
Message-ID: <523484.c4830904750@nixpkgs.nixlore.dev>
In-Reply-To: <523484@nixpkgs.nixlore.dev>
References: <523484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523484#issuecomment-4830904750
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly, this seems currently to be unavoidable, unless we pin the deps folder name to the `nodejs` version: https://github.com/NixOS/nixpkgs/pull/492436#issuecomment-4708149630

The update from `nodejs-24.15.0` to `nodejs-24.16.0` changed the list of installed packages:

```
old -> /nix/store/phjj6m5sc2j42sfszsydaviqnwjz17z2-authentik-webui-deps-2026.5.3
new -> /nix/store/dqhdhv5gp03sx7fb85i9c333bs4cgy6s-authentik-webui-deps-2026.5.3
```

```shell
# LC_ALL=C.utf-8 diff -ru old/ new/
Only in old/node_modules: @emnapi
diff: old/node_modules/@goauthentik/api: No such file or directory
Only in old/node_modules/@napi-rs: wasm-runtime
Only in old/node_modules: @tybys
diff: old/node_modules/formdata-polyfill: No such file or directory
diff: old/node_modules/lex: No such file or directory
diff: old/node_modules/node-domexception: No such file or directory
```

(`No such file or directory` is the result of a broken symlink to the `packages` folder)
