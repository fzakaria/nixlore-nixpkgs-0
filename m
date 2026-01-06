From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vscode-extensions.vadimcn.vscode-lldb:_1.11.4_?= =?utf-8?q?=E2=86=92_1.12.0?=
Date: Tue, 06 Jan 2026 02:31:46 +0000
Message-ID: <468237.rc2663376277@nixpkgs.nixlore.dev>
In-Reply-To: <468237.patch.d6be73f832ae@nixpkgs.nixlore.dev>
References: <468237@nixpkgs.nixlore.dev> <468237.patch.d6be73f832ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468237#discussion_r2663376277
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/adapter.nix b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/adapter.nix
> @@ -24,15 +24,18 @@ rustPlatform.buildRustPackage {
> [...]
>    # The LLDB_* variables are used in adapter/lldb/build.rs.
>    "CC_${LLVM_TRIPLE}" = "${stdenv.cc}/bin/cc";
>    "CXX_${LLVM_TRIPLE}" = "${stdenv.cc}/bin/c++";
> +  LLDB_DYLIB =
> +    if stdenv.buildPlatform.isDarwin then
> +      "${lib.getLib lldb}/lib/liblldb.dylib"
> +    else
> +      "${lib.getLib lldb}/lib/liblldb.so";

```suggestion
  LLDB_DYLIB = "${lib.getLib lldb}/lib/liblldb${stdenv.hostPlatform.extensions.sharedLibrary}";
```

This removes the need for the conditional.
