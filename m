From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libedgetpu: pin abseil-cpp to c++17 for gcc 16
Date: Mon, 28 Sep 2026 19:35:06 +0000
Message-ID: <567987.patch.6f4b6d39faf2@nixpkgs.nixlore.dev>
In-Reply-To: <567987@nixpkgs.nixlore.dev>
References: <567987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567987/commits/6f4b6d39faf22554f32381a5a00483fdda60c6f1
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gcc 16 defaults to c++20, so the abseil-cpp we provide to libedgetpu
builds with it as well. since abseil exposes different api surface based
on the standard, it needs to match libedgetpu, which we pin to c++17.
---
 pkgs/by-name/li/libedgetpu/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libedgetpu/package.nix b/pkgs/by-name/li/libedgetpu/package.nix
index 7fc12afe8f19..56a3b59c85d7 100644
--- a/pkgs/by-name/li/libedgetpu/package.nix
+++ b/pkgs/by-name/li/libedgetpu/package.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation {
   ];
 
   buildInputs = [
-    abseil-cpp
+    (abseil-cpp.override { cxxStandard = "17"; })
     libusb1
     flatbuffers_23_5_26
   ];
