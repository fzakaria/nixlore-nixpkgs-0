From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] chromium: wire `passthru.tests`
Date: Thu, 29 Oct 2026 18:56:48 +0000
Message-ID: <580634.patch.8753215a1aab@nixpkgs.nixlore.dev>
In-Reply-To: <580634@nixpkgs.nixlore.dev>
References: <580634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580634/commits/8753215a1aabbf5f6ec91ce0b3325fde2e690c41
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/chromium/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index 25a2463a2ec0..3880f928ca51 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -22,6 +22,7 @@
   lib,
   libkrb5,
   widevine-cdm,
+  nixosTests,
 
   # package customization
   # Note: enable* flags should not require full rebuilds (i.e. only affect the wrapper)
@@ -194,5 +195,8 @@ stdenv.mkDerivation {
     inherit (chromium) upstream-info browser;
     mkDerivation = chromium.mkChromiumDerivation;
     inherit sandboxExecutableName;
+    tests = {
+      nixos = if ungoogled then nixosTests.ungoogled-chromium else nixosTests.chromium;
+    };
   };
 }
