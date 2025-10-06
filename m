From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] espeak-ng: fix build with ucdSupport against CMake >= 4.0
Date: Mon, 06 Oct 2025 11:55:56 +0000
Message-ID: <449109.patch.e938b1e247f8@nixpkgs.nixlore.dev>
In-Reply-To: <449109@nixpkgs.nixlore.dev>
References: <449109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449109/commits/e938b1e247f8ae9ba8aa214d680bfac056998deb
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/espeak-ng/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/audio/espeak-ng/default.nix b/pkgs/applications/audio/espeak-ng/default.nix
index 71aa235bd663..0afba656b601 100644
--- a/pkgs/applications/audio/espeak-ng/default.nix
+++ b/pkgs/applications/audio/espeak-ng/default.nix
@@ -47,6 +47,11 @@ let
 
     sourceRoot = "${src.name}/src/ucd-tools";
 
+    # fix compatibility with CMake (https://cmake.org/cmake/help/v4.0/policy/CMP0000.html)
+    postPatch = ''
+      echo 'cmake_minimum_required(VERSION 4.0)' >> CMakeLists.txt
+    '';
+
     nativeBuildInputs = [ cmake ];
 
     installPhase = ''
