From: "Adam Thompson-Sharpe" <hi@adamts.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] anki: add update script
Date: Fri, 06 Nov 2026 14:26:59 +0000
Message-ID: <584031.patch.b4a914958721@nixpkgs.nixlore.dev>
In-Reply-To: <584031@nixpkgs.nixlore.dev>
References: <584031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584031/commits/b4a914958721a893aa17987ff7a6d7153bcfe34c
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses the update script combinator to also bump
`python3Packages.anki-mac-helper` as needed.
---
 pkgs/by-name/an/anki/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix
index abd4aa807588..76cc8496c76e 100644
--- a/pkgs/by-name/an/anki/package.nix
+++ b/pkgs/by-name/an/anki/package.nix
@@ -11,6 +11,8 @@
   ninja,
   callPackage,
   nixosTests,
+  nix-update-script,
+  _experimental-update-script-combinators,
   nodejs,
   jq,
   protobuf_31,
@@ -353,6 +355,10 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     inherit python;
     withAddons = ankiAddons: callPackage ./with-addons.nix { inherit ankiAddons; };
     tests.anki-sync-server = nixosTests.anki-sync-server;
+    updateScript = _experimental-update-script-combinators.sequence [
+      (nix-update-script { })
+      python.pkgs.anki-mac-helper.updateScript
+    ];
   };
 
   meta = {
