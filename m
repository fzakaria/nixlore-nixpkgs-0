From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-support/meson: Correct cpu_family values for POWER
Date: Sun, 27 Jul 2025 09:40:46 +0000
Message-ID: <428810.patch.2ee8b43c1481@nixpkgs.nixlore.dev>
In-Reply-To: <428810@nixpkgs.nixlore.dev>
References: <428810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428810/commits/2ee8b43c148135cfabac914b4e2d2842031764da
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Endianness is not included in the value.
---
 pkgs/build-support/lib/meson.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/build-support/lib/meson.nix b/pkgs/build-support/lib/meson.nix
index 76f458cdd9c8..e6ae12392eec 100644
--- a/pkgs/build-support/lib/meson.nix
+++ b/pkgs/build-support/lib/meson.nix
@@ -11,6 +11,10 @@ let
       "arm"
     else if isx86_32 then
       "x86"
+    else if isPower64 then
+      "ppc64"
+    else if isPower then
+      "ppc"
     else
       platform.uname.processor;
 
