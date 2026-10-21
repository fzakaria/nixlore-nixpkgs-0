From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bitritter: update-script exclude pre-releases
Date: Wed, 21 Oct 2026 20:20:25 +0000
Message-ID: <576987.patch.0eef2124b70b@nixpkgs.nixlore.dev>
In-Reply-To: <576987@nixpkgs.nixlore.dev>
References: <576987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576987/commits/0eef2124b70b3c79551004e23539370a328fea12
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitritter/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/bitritter/package.nix b/pkgs/by-name/bi/bitritter/package.nix
index fe86efd5d202..bcc12a057cff 100644
--- a/pkgs/by-name/bi/bitritter/package.nix
+++ b/pkgs/by-name/bi/bitritter/package.nix
@@ -53,7 +53,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   mesonBuildType = "release";
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "(.*)(?<!pre)$"
+    ];
+  };
 
   meta = {
     description = "A Bitwarden compatible client designed for mobile Linux ";
