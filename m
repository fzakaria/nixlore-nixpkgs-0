From: "Eric Berquist" <eric.berquist@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.zulip-emoji-mapping: enable structuredAttrs
Date: Sun, 27 Sep 2026 02:39:05 +0000
Message-ID: <567317.patch.dc243ca2ab9a@nixpkgs.nixlore.dev>
In-Reply-To: <567317@nixpkgs.nixlore.dev>
References: <567317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567317/commits/dc243ca2ab9a3074655315fc5a500babe2d9cacf
X-GitHub-Login: berquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zulip-emoji-mapping/default.nix         | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/zulip-emoji-mapping/default.nix b/pkgs/development/python-modules/zulip-emoji-mapping/default.nix
index bcaba9037120..43973a52ce74 100644
--- a/pkgs/development/python-modules/zulip-emoji-mapping/default.nix
+++ b/pkgs/development/python-modules/zulip-emoji-mapping/default.nix
@@ -5,15 +5,16 @@
   poetry-core,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "zulip-emoji-mapping";
   version = "1.0.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "GearKite";
     repo = "zulip-emoji-mapping";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-logm5uAnLAcFqI7mUxKEO9ZmHqRkd6CFiCW4B5tqZzg=";
   };
 
@@ -41,4 +42,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ robertrichter ];
   };
-}
+})
