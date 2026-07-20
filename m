From: "Assistant" <assistant.moetron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncplay: apply TLS fix patch
Date: Mon, 20 Jul 2026 15:41:58 +0000
Message-ID: <543895.patch.0eb201f73bc5@nixpkgs.nixlore.dev>
In-Reply-To: <543895@nixpkgs.nixlore.dev>
References: <543895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543895/commits/0eb201f73bc5b002a9e65bc21ff41467cdd04843
X-GitHub-Login: Assistant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syncplay/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/sy/syncplay/package.nix b/pkgs/by-name/sy/syncplay/package.nix
index 84cede3607ff..41b0677d63ba 100644
--- a/pkgs/by-name/sy/syncplay/package.nix
+++ b/pkgs/by-name/sy/syncplay/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   python3Packages,
   qt6,
   enableGUI ? true,
@@ -22,6 +23,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   patches = [
     ./trusted_certificates.patch
+    # https://github.com/Syncplay/syncplay/pull/775
+    # Remove next update
+    (fetchpatch {
+      name = "pyopenssl_fix.patch";
+      url = "https://patch-diff.githubusercontent.com/raw/Syncplay/syncplay/pull/775.patch";
+      hash = "sha256-6bJZtWgb9e7ZK51xjkghloIVQRdLI2UJiVa4fyxDa5w=";
+    })
   ];
 
   buildInputs = lib.optionals enableGUI [
