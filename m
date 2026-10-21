From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] passage: signal pass.withExtensions that we don't have passmenu to wrap
Date: Wed, 21 Oct 2026 12:30:44 +0000
Message-ID: <576816.patch.872a44160813@nixpkgs.nixlore.dev>
In-Reply-To: <576816@nixpkgs.nixlore.dev>
References: <576816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576816/commits/872a4416081382c0c4b956ecc561ed9b582bfc72
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #576711
---
 pkgs/by-name/pa/passage/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/passage/package.nix b/pkgs/by-name/pa/passage/package.nix
index e12e50544994..57db5a8dce61 100644
--- a/pkgs/by-name/pa/passage/package.nix
+++ b/pkgs/by-name/pa/passage/package.nix
@@ -91,7 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
     "WITH_ALLCOMP=yes"
   ];
   passthru = {
-    withExtensions = pass.withExtensions.override {
+    withExtensions = (pass.override { dmenuSupport = false; }).withExtensions.override {
       pass = passage;
       brokenExtensions = extensionsNotSupportinPassage;
     };
