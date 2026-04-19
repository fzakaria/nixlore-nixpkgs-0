From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tinyproxy: add patch for CVE-2026-31842
Date: Sun, 19 Apr 2026 15:12:47 +0000
Message-ID: <511418.patch.e0b1609b9cc0@nixpkgs.nixlore.dev>
In-Reply-To: <511418@nixpkgs.nixlore.dev>
References: <511418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511418/commits/e0b1609b9cc0d0f2a488f462b8dd2e6ee3bd5f54
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a0ecf8fa7e9d42563bbce0535b3cba8034bff424)
---
 pkgs/by-name/ti/tinyproxy/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ti/tinyproxy/package.nix b/pkgs/by-name/ti/tinyproxy/package.nix
index b06a961c36c1..926e331c3366 100644
--- a/pkgs/by-name/ti/tinyproxy/package.nix
+++ b/pkgs/by-name/ti/tinyproxy/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   autoreconfHook,
   perl,
   nixosTests,
@@ -19,6 +20,15 @@ stdenv.mkDerivation rec {
     owner = "tinyproxy";
   };
 
+  patches = [
+    # Fix case-sensitive matching of "chunked" (CVE-2026-31842)
+    (fetchpatch2 {
+      name = "fix-chunked-case-sensitivity.patch";
+      url = "https://github.com/tinyproxy/tinyproxy/commit/879bf844abffa0bf5fae6aff0c73179024dd9f98.patch";
+      hash = "sha256-Nav3nXyxdoM/tIvfyPJHEYEjAtrRrJlvkMXzsQCZan4=";
+    })
+  ];
+
   # perl is needed for man page generation.
   nativeBuildInputs = [
     autoreconfHook
