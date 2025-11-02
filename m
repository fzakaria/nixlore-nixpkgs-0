From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whisper: set knownVulnerabilities due to dated vendored libraries
Date: Sun, 02 Nov 2025 19:14:12 +0000
Message-ID: <457885.patch.afc8879d24e1@nixpkgs.nixlore.dev>
In-Reply-To: <457885@nixpkgs.nixlore.dev>
References: <457885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457885/commits/afc8879d24e14907f90030685c224c4cb816df48
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

whisper vendors libraries acof, aelf, deflate, bzip2, zlib
that haven't been updated in 6-8 years
---
 pkgs/by-name/wh/whisper/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/wh/whisper/package.nix b/pkgs/by-name/wh/whisper/package.nix
index 9ce1836b25d3..ae12ed7140d3 100644
--- a/pkgs/by-name/wh/whisper/package.nix
+++ b/pkgs/by-name/wh/whisper/package.nix
@@ -51,6 +51,15 @@ stdenv.mkDerivation rec {
     broken = stdenv.hostPlatform.isDarwin;
     description = "Short read sequence mapper";
     license = licenses.gpl3;
+    # vendored libraries acof, aelf, deflate, bzip2, zlib
+    # https://github.com/refresh-bio/Whisper/issues/18
+    knownVulnerabilities = [
+      # src/libs/libz.a from 2017
+      "CVE-2018-25032"
+      "CVE-2022-37434"
+      # src/libs/libbzip2.lib
+      "CVE-2019-12900"
+    ];
     homepage = "https://github.com/refresh-bio/whisper";
     maintainers = with maintainers; [ jbedo ];
     platforms = platforms.x86_64;
