From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openvpn3: fix build with C++20
Date: Fri, 02 Oct 2026 07:56:41 +0000
Message-ID: <569341.patch.45b73d0713f2@nixpkgs.nixlore.dev>
In-Reply-To: <569341@nixpkgs.nixlore.dev>
References: <569341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569341/commits/45b73d0713f21b09b2265cb791c48f036b87b107
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (GPT 5.6 Terra)
---
 pkgs/by-name/op/openvpn3/package.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/by-name/op/openvpn3/package.nix b/pkgs/by-name/op/openvpn3/package.nix
index 0673aa532f06..df2ac6cb95a6 100644
--- a/pkgs/by-name/op/openvpn3/package.nix
+++ b/pkgs/by-name/op/openvpn3/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  fetchpatch2,
   fetchurl,
   fetchFromGitHub,
   asio_1_32_0,
@@ -51,6 +52,25 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./0001-handle-result-from-DcoKeyConfig_ParseFromString.patch
+    (fetchpatch2 {
+      # Require C++20 for abseil-cpp 202608.
+      url = "https://github.com/OpenVPN/openvpn3-linux/commit/f6b84daf83ef507a78ca4af32bf4a55470ba0043.patch?full_index=1";
+      hash = "sha256-nzlZvOOt1T84mZ9odmdIsBsioxvakzKzmRw6+nlwPzs=";
+    })
+    (fetchpatch2 {
+      # Avoid C++20 mixed-enum bitwise warnings.
+      url = "https://github.com/OpenVPN/openvpn3/commit/f3e7d10dfb787de592a3b50bbe47b8a421c8d185.patch?full_index=1";
+      hash = "sha256-17jBA3lWFklxVbu/JoH6VBlBT9BpP4wAlKncGmjLqkc=";
+      extraPrefix = "openvpn3-core/";
+      stripLen = 1;
+    })
+    (fetchpatch2 {
+      # Avoid C++20 mixed-enum arithmetic warnings.
+      url = "https://github.com/OpenVPN/openvpn3/commit/11ab894befb781a3c255e64a53571f2fd697bdfe.patch?full_index=1";
+      hash = "sha256-BNR+n0g6Xkb2iAWloZy6gobxvu/KRhRkCGZJbtZXg4A=";
+      extraPrefix = "openvpn3-core/";
+      stripLen = 1;
+    })
   ];
 
   prePatch = ''
