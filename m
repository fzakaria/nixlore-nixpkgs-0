From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixd: add versionCheckHook
Date: Wed, 30 Sep 2026 10:12:59 +0000
Message-ID: <568564.patch.9d80e2d731c8@nixpkgs.nixlore.dev>
In-Reply-To: <568564@nixpkgs.nixlore.dev>
References: <568564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568564/commits/9d80e2d731c890a476627333396cced5993b529f
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/language-servers/nixd/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/language-servers/nixd/default.nix b/pkgs/development/tools/language-servers/nixd/default.nix
index 4fc0731c5523..29dfef0cd602 100644
--- a/pkgs/development/tools/language-servers/nixd/default.nix
+++ b/pkgs/development/tools/language-servers/nixd/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  versionCheckHook,
   boost,
   gtest,
   llvmPackages,
@@ -164,6 +165,9 @@ in
       # See https://github.com/nix-community/nixd/issues/519
       doCheck = false;
 
+      doInstallCheck = true;
+      nativeInstallCheckInputs = [ versionCheckHook ];
+
       passthru = {
         updateScript = nix-update-script { };
         tests.version = testers.testVersion { package = nixd; };
