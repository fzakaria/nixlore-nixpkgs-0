From: "Fr4nk1inCs" <Fr4nk1inCs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vadimcn.vscode-lldb: fix keytar issue on darwin
Date: Tue, 14 Oct 2025 19:15:18 +0000
Message-ID: <451937.rc2430179693@nixpkgs.nixlore.dev>
In-Reply-To: <451937.rc2430118077@nixpkgs.nixlore.dev>
References: <451937@nixpkgs.nixlore.dev> <451937.rc2430118077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451937#discussion_r2430179693
X-GitHub-Login: Fr4nk1inCs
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

Thanks for your comment, I've modified the code as suggested.
