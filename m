From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcpelauncher-client: fix aarch64-linux build with Linux 7 headers
Date: Wed, 18 Nov 2026 19:37:22 +0000
Message-ID: <590040.patch.ad40bd3b42fc@nixpkgs.nixlore.dev>
In-Reply-To: <590040@nixpkgs.nixlore.dev>
References: <590040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590040/commits/ad40bd3b42fc8935b97577c5bc82da54f64803ac
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/mc/mcpelauncher-client/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/mc/mcpelauncher-client/package.nix b/pkgs/by-name/mc/mcpelauncher-client/package.nix
index 7f6d690d8dde..9f811d769621 100644
--- a/pkgs/by-name/mc/mcpelauncher-client/package.nix
+++ b/pkgs/by-name/mc/mcpelauncher-client/package.nix
@@ -56,6 +56,11 @@ clangStdenv.mkDerivation (finalAttrs: {
 
     substituteInPlace file-picker/src/file_picker_zenity.cpp \
       --replace-fail 'EXECUTABLE_NAME = "zenity"' 'EXECUTABLE_NAME = "${lib.getExe zenity}"'
+
+    # The bundled linux/types.h stub shadows the kernel's and lacks __u128,
+    # which asm/sigcontext.h uses on aarch64 since Linux 7 headers
+    echo 'typedef unsigned __int128 __u128 __attribute__((aligned(16)));' \
+      >> mcpelauncher-linker/include/linux/types.h
   '';
 
   # FORTIFY_SOURCE breaks libc_shim and the project will fail to compile
