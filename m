From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emilua: 0.12.1 -> 0.12.2
Date: Wed, 02 Dec 2026 17:50:33 +0000
Message-ID: <596726.patch.8b203dc4cc5c@nixpkgs.nixlore.dev>
In-Reply-To: <596726@nixpkgs.nixlore.dev>
References: <596726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596726/commits/8b203dc4cc5c954dcf11f89b8a034bd552349b38
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream now requires Boost >= 1.92, while the default is still 1.91. Use boost192 until the default is bumped.

https://gitlab.com/emilua/emilua/-/compare/v0.12.1...v0.12.2

Assisted-by: OpenCode (DeepSeek 4.1 Flash 1017)
---
 pkgs/development/interpreters/emilua/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/emilua/default.nix b/pkgs/development/interpreters/emilua/default.nix
index f039c64cde8b..44141623b74e 100644
--- a/pkgs/development/interpreters/emilua/default.nix
+++ b/pkgs/development/interpreters/emilua/default.nix
@@ -8,7 +8,7 @@
   gperf,
   gawk,
   pkg-config,
-  boost,
+  boost192,
   fmt,
   luajit_openresty,
   ncurses,
@@ -27,15 +27,19 @@
   emilua, # this package
 }:
 
+let
+  # Emilua 0.12.2 requires Boost >= 1.92, while the default is still 1.91.
+  boost = boost192;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "emilua";
-  version = "0.12.1";
+  version = "0.12.2";
 
   src = fetchFromGitLab {
     owner = "emilua";
     repo = "emilua";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-h/uC5yAj64A5cVQN6XPVlFg+mDFdugwWblp6qNoU824=";
+    hash = "sha256-OrgHBDuPBqqo2enaiuhrFPRK06LsEo1xuQLKOHpHZDI=";
   };
 
   propagatedBuildInputs = [
