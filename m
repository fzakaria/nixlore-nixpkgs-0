From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open5gs: CVE-2026-90707 back-apply fix
Date: Thu, 03 Dec 2026 21:34:48 +0000
Message-ID: <597217.patch.e6c933178e4a@nixpkgs.nixlore.dev>
In-Reply-To: <597217@nixpkgs.nixlore.dev>
References: <597217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597217/commits/e6c933178e4aa69ca9286dca5311c749a777d51c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #563472.

(cherry picked from commit 8d3e68b3ec02f9e3db7e090e44dcb22f606e3e57)
---
 pkgs/by-name/op/open5gs/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/op/open5gs/package.nix b/pkgs/by-name/op/open5gs/package.nix
index 462b464f8837..089ca057f434 100644
--- a/pkgs/by-name/op/open5gs/package.nix
+++ b/pkgs/by-name/op/open5gs/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch2,
   meson,
   ninja,
   talloc,
@@ -61,6 +62,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-e8iCcgJRJFEdVN3TeNwFFbBkShZebxKqvsCpBv/WLVk=";
   };
 
+  patches = [
+    # CVE-2026-90707
+    # https://github.com/NixOS/nixpkgs/issues/563472
+    # https://github.com/open5gs/open5gs/pull/4705
+    (fetchpatch2 {
+      url = "https://github.com/open5gs/open5gs/commit/ddd683a35f8aaac2b7b9884a24cd53bddfc65238.patch?full_index=1";
+      hash = "sha256-0y9iF37VGCB6virRVhOBzTtdkuuutltsZtCYCvAn4G4=";
+    })
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
