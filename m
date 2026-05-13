From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libz: fix dylib rpath on darwin
Date: Wed, 13 May 2026 18:30:02 +0000
Message-ID: <519877.patch.2059f74acd03@nixpkgs.nixlore.dev>
In-Reply-To: <519877@nixpkgs.nixlore.dev>
References: <519877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519877/commits/2059f74acd03767be9bd0149b904c6585146bb8f
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libz/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libz/package.nix b/pkgs/by-name/li/libz/package.nix
index 626aa1f0f573..6e351e7bb43e 100644
--- a/pkgs/by-name/li/libz/package.nix
+++ b/pkgs/by-name/li/libz/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitLab,
   gitUpdater,
+  fixDarwinDylibNames,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -16,6 +17,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-tr9r0X+iHz3LZFgIxi3JMQUnSlyTRtAIhtjwI+DIhpc=";
   };
 
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    fixDarwinDylibNames
+  ];
+
   outputs = [
     "out"
     "dev"
