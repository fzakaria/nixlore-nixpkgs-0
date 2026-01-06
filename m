From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vscode-extensions.vadimcn.vscode-lldb:_1.11.4_?= =?utf-8?q?=E2=86=92_1.12.0?=
Date: Tue, 06 Jan 2026 02:32:48 +0000
Message-ID: <468237.rc2663377805@nixpkgs.nixlore.dev>
In-Reply-To: <468237.rc2663020188@nixpkgs.nixlore.dev>
References: <468237@nixpkgs.nixlore.dev> <468237.rc2663020188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468237#discussion_r2663377805
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/adapter.nix b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/adapter.nix
> @@ -24,15 +24,18 @@ rustPlatform.buildRustPackage {
> [...]
> +  cargoHash = "sha256-fuUTLdavMiYfpyxctXes2GJCsNZd5g1d4B/v+W/Rnu8=";
> 
>    # Environment variables, based on <https://github.com/vadimcn/codelldb/blob/master/cargo_config.unix.toml>
>    # The LLDB_* variables are used in adapter/lldb/build.rs.
>    "CC_${LLVM_TRIPLE}" = "${stdenv.cc}/bin/cc";
>    "CXX_${LLVM_TRIPLE}" = "${stdenv.cc}/bin/c++";
> +  LLDB_DYLIB =
> +    if stdenv.buildPlatform.isDarwin then

See below. `stdenv.hostPlatform.extensions.sharedLibrary` can do this without the platform conditional.
