From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] opentimelineio: fix not actually building against rapidjson
Date: Thu, 05 Nov 2026 03:48:42 +0000
Message-ID: <583448.patch.58903c699450@nixpkgs.nixlore.dev>
In-Reply-To: <583448@nixpkgs.nixlore.dev>
References: <583448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583448/commits/58903c699450f376b4b5802e83f2af01b1005584
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream will default to using its vendored RapidJSON src, but that is
in a Git module (so not present in the src here), and upstream has a bug
(fixed upstream in 3a635fa97a798832a3bcec6963159638106bdd7b) that will
silently just not build against RapidJSON if vendored src is not
present. So specify this flag to ensure it looks for system RapidJSON.
---
 pkgs/by-name/op/opentimelineio/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/opentimelineio/package.nix b/pkgs/by-name/op/opentimelineio/package.nix
index c74781883825..52738e6fcbe7 100644
--- a/pkgs/by-name/op/opentimelineio/package.nix
+++ b/pkgs/by-name/op/opentimelineio/package.nix
@@ -33,6 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     "-DOTIO_DEPENDENCIES_INSTALL=0"
     "-DOTIO_FIND_IMATH=1"
+    "-DOTIO_FIND_RAPIDJSON=1"
   ];
 
   meta = {
