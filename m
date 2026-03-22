From: "Mrmaxmeier" <Mrmaxmeier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mitmproxy-linux: fix fetchCargoVendor path
Date: Sun, 22 Mar 2026 16:22:00 +0000
Message-ID: <502241.patch.ef3e770dea3b@nixpkgs.nixlore.dev>
In-Reply-To: <502241@nixpkgs.nixlore.dev>
References: <502241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502241/commits/ef3e770dea3bd577ed634ddaeddebecc2b6ff57c
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #387337 changed the directory layout of the vendored sources to include
a sub directory per dependency type.
---
 pkgs/development/python-modules/mitmproxy-linux/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mitmproxy-linux/default.nix b/pkgs/development/python-modules/mitmproxy-linux/default.nix
index 342ef131b55b..085f9cdbf645 100644
--- a/pkgs/development/python-modules/mitmproxy-linux/default.nix
+++ b/pkgs/development/python-modules/mitmproxy-linux/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage {
   pyproject = true;
 
   postPatch = ''
-    substituteInPlace ../mitmproxy-rs-*-vendor/aya-build-*/src/lib.rs \
+    substituteInPlace ../mitmproxy-rs-*-vendor/*/aya-build-*/src/lib.rs \
       --replace-fail '"+nightly",' "" \
       --replace-fail '"-Z",' "" \
       --replace-fail '"build-std=core",' ""
