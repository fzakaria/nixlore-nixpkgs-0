From: "ilian" <git@ilian.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpcs3: use GitHub releases to find package updates
Date: Sat, 15 Aug 2026 15:54:34 +0000
Message-ID: <553021.patch.7aa7dbbc38de@nixpkgs.nixlore.dev>
In-Reply-To: <553021@nixpkgs.nixlore.dev>
References: <553021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553021/commits/7aa7dbbc38de7e7fa950f4a0ae3801b3aa7ee160
X-GitHub-Login: ilian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use release metadata so unrelated repository tags cannot become the
package version. Prior to this change, the latest invocation of
nix-update selected vcpkg-v1.0:
https://github.com/NixOS/nixpkgs/commit/b52b108
---
 pkgs/by-name/rp/rpcs3/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/rp/rpcs3/package.nix b/pkgs/by-name/rp/rpcs3/package.nix
index 7512f439e6c4..8c664c9e3778 100644
--- a/pkgs/by-name/rp/rpcs3/package.nix
+++ b/pkgs/by-name/rp/rpcs3/package.nix
@@ -64,7 +64,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-KTF2Oj1p+EplRgWQ/We8mqu60h161/1gniKWjVAvAso=";
   };
 
-  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version=branch"
+      "--use-github-releases"
+    ];
+  };
 
   patches = [
     # FFmpeg 9 removed AVCodec.pix_fmts; drop the check (RPCS3/rpcs3@a8dd0535935a).
