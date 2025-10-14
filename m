From: "Fr4nk1in" <fushen@mail.ustc.edu.cn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.vadimcn.vscode-lldb: fix keytar issue on darwin
Date: Tue, 14 Oct 2025 12:32:34 +0000
Message-ID: <451937.patch.c4a4d0cdf256@nixpkgs.nixlore.dev>
In-Reply-To: <451937@nixpkgs.nixlore.dev>
References: <451937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451937/commits/c4a4d0cdf2564ebd2ffe3ddf18ad9ba4b980615f
X-GitHub-Login: Fr4nk1inCs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/vadimcn.vscode-lldb/node_deps.nix     | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/node_deps.nix b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/node_deps.nix
index 7e808175ee9c..d9ab939c5dac 100644
--- a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/node_deps.nix
+++ b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/node_deps.nix
@@ -1,9 +1,12 @@
 {
+  lib,
   buildNpmPackage,
 
+  stdenv,
   libsecret,
   python3,
   pkg-config,
+  clang_20,
 
   pname,
   src,
@@ -18,7 +21,8 @@ buildNpmPackage {
   nativeBuildInputs = [
     python3
     pkg-config
-  ];
+  ]
+  ++ lib.optionals stdenv.isDarwin [ clang_20 ]; # clang_21 breaks keytar
 
   buildInputs = [ libsecret ];
 
