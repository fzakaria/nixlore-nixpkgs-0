From: "Thinkofname" <Thinkofname@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode: 1.133.0 -> 1.135.0
Date: Sat, 05 Sep 2026 13:51:13 +0000
Message-ID: <556867.rc3940818465@nixpkgs.nixlore.dev>
In-Reply-To: <556867.patch.9ac553db7398@nixpkgs.nixlore.dev>
References: <556867@nixpkgs.nixlore.dev> <556867.patch.9ac553db7398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556867#discussion_r3940818465
X-GitHub-Login: Thinkofname
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -426,6 +426,9 @@ stdenv.mkDerivation (
>          + ''
>            ln -rs "$unpacked" "$packed"
>          ''
> +        + ''
> +          rm -rf "resources/app/node_modules.asar.unpacked"

I think this broke syntax highlighting:
```
2026-09-05 14:27:01.342 [error] [AgentHost:stderr] failed to asynchronously prepare wasm: Error: ENOENT: no such file or directory, open '/nix/store/ng1wwmlq1zvnm54a79p87mw59ni6z5w1-vscode-1.135.0/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/tree-sitter-wasm/wasm/tree-sitter.wasm'
```
