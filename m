From: "Cow" <cow@cow.computer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] khal: Fix build
Date: Wed, 21 Oct 2026 03:29:41 +0000
Message-ID: <576662.patch.8d96d132d1cf@nixpkgs.nixlore.dev>
In-Reply-To: <576662@nixpkgs.nixlore.dev>
References: <576662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576662/commits/8d96d132d1cfe14af26afff1c4e4811aa255c04b
X-GitHub-Login: codec0w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kh/khal/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kh/khal/package.nix b/pkgs/by-name/kh/khal/package.nix
index 95213d1d1a9b..2f471375bbae 100644
--- a/pkgs/by-name/kh/khal/package.nix
+++ b/pkgs/by-name/kh/khal/package.nix
@@ -63,9 +63,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "doc"
     "man"
   ];
+
+  # TODO: revert to [ "html" "man" ] once #573479 is on unstable
   sphinxBuilders = [
-    "html"
-    "man"
+    "html man"
   ];
 
   postInstall = ''
