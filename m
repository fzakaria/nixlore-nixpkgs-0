From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vadimcn.vscode-lldb: fix keytar issue on darwin
Date: Tue, 14 Oct 2025 18:46:32 +0000
Message-ID: <451937.rc2430118077@nixpkgs.nixlore.dev>
In-Reply-To: <451937.patch.c4a4d0cdf256@nixpkgs.nixlore.dev>
References: <451937@nixpkgs.nixlore.dev> <451937.patch.c4a4d0cdf256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451937#discussion_r2430118077
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/node_deps.nix b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/node_deps.nix
> @@ -18,7 +21,8 @@ buildNpmPackage {
>    nativeBuildInputs = [
>      python3
>      pkg-config
> -  ];
> +  ]
> +  ++ lib.optional stdenv.isDarwin [ clang_20 ]; # clang_21 breaks keytar

```suggestion
  ++ lib.optionals stdenv.isDarwin [ clang_20 ]; # clang_21 breaks keytar
```
