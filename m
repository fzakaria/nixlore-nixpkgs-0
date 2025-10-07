From: "Linus Karl" <linus@lotz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limesuite: fix build with cmake 4
Date: Tue, 07 Oct 2025 22:13:30 +0000
Message-ID: <449680.patch.734df2a998a1@nixpkgs.nixlore.dev>
In-Reply-To: <449680@nixpkgs.nixlore.dev>
References: <449680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449680/commits/734df2a998a12902a1c7275898d2ac3923af6697
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/limesuite/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/radio/limesuite/default.nix b/pkgs/applications/radio/limesuite/default.nix
index e54c5974c192..077636b3ea91 100644
--- a/pkgs/applications/radio/limesuite/default.nix
+++ b/pkgs/applications/radio/limesuite/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   cmake,
   sqlite,
   wxGTK32,
@@ -25,6 +26,13 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-f1cXrkVCIc1MqTvlCUBFqzHLhIVueybVxipNZRlF2gE=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/myriadrf/LimeSuite/commit/4e5ad459d50c922267a008e5cecb3efdbff31f09.patch?full_index=1";
+      hash = "sha256-KEGnezDYxvNewxT5aGdJ3txgkT+pw9qRDQ15GLqGGh8=";
+    })
+  ];
+
   nativeBuildInputs = [ cmake ];
 
   cmakeFlags = [
