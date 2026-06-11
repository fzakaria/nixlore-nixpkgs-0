From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openrsync: modernize
Date: Thu, 11 Jun 2026 17:42:58 +0000
Message-ID: <530801.patch.561f7bb9c927@nixpkgs.nixlore.dev>
In-Reply-To: <530801@nixpkgs.nixlore.dev>
References: <530801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530801/commits/561f7bb9c92738f28b649a75998ef00d95e67a83
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/op/openrsync/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openrsync/package.nix b/pkgs/by-name/op/openrsync/package.nix
index a26b95a6b74b..e456db092644 100644
--- a/pkgs/by-name/op/openrsync/package.nix
+++ b/pkgs/by-name/op/openrsync/package.nix
@@ -16,8 +16,12 @@ stdenv.mkDerivation {
     hash = "sha256-9ApkHIak1/XQn1nMwdC0iiZEzZI2gHCOIj8P6bQPFyA=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+  enableParallelBuilding = true;
+
   # Uses oconfigure
-  prefixKey = "PREFIX=";
+  env.prefixKey = "PREFIX=";
 
   passthru.updateScript = nix-update-script {
     extraArgs = [
