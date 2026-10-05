From: "2youg1" <L2youg1@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] sprawling: format application version expression
Date: Mon, 05 Oct 2026 12:35:52 +0000
Message-ID: <570496.patch.6404f2f0971b@nixpkgs.nixlore.dev>
In-Reply-To: <570496@nixpkgs.nixlore.dev>
References: <570496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570496/commits/6404f2f0971b85f5f854ab98cc9ce964dcc710d8
X-GitHub-Login: 2youg1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/sprawling/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/sprawling/package.nix b/pkgs/by-name/sp/sprawling/package.nix
index 0f8a630d24c5..61a437bca9cb 100644
--- a/pkgs/by-name/sp/sprawling/package.nix
+++ b/pkgs/by-name/sp/sprawling/package.nix
@@ -32,7 +32,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    applicationVersion = lib.concatStringsSep "." (lib.take 3 (lib.versions.splitVersion finalAttrs.version));
+    applicationVersion = lib.concatStringsSep "." (
+      lib.take 3 (lib.versions.splitVersion finalAttrs.version)
+    );
     resourceDir = "share/${finalAttrs.pname}";
     updateScript = nix-update-script {
       extraArgs = [ "--version=unstable" ];
