From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usbguard: build with '-std=c++20'
Date: Wed, 30 Sep 2026 15:05:08 +0000
Message-ID: <568695.patch.804af16f3e4c@nixpkgs.nixlore.dev>
In-Reply-To: <568695@nixpkgs.nixlore.dev>
References: <568695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568695/commits/804af16f3e4c8fe67e3ff72c283bdaa96648dfbc
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Must match abseil-cpp's c++ version.

Fixes: https://github.com/NixOS/nixpkgs/issues/568672
---
 pkgs/by-name/us/usbguard/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/us/usbguard/package.nix b/pkgs/by-name/us/usbguard/package.nix
index 5f575755a7fb..2a9dea3f724c 100644
--- a/pkgs/by-name/us/usbguard/package.nix
+++ b/pkgs/by-name/us/usbguard/package.nix
@@ -65,6 +65,11 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-polkit"
   ];
 
+  postPatch = ''
+    substituteInPlace configure.ac \
+      --replace-fail '-std=c++17' '-std=c++20'
+  '';
+
   enableParallelBuilding = true;
 
   postInstall = ''
