From: "w191923" <eymeric.dechelette@magellangroup.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ovn: fix tests with scapy 2.8.0
Date: Thu, 15 Oct 2026 12:27:16 +0000
Message-ID: <574435.patch.364a83cad9f2@nixpkgs.nixlore.dev>
In-Reply-To: <574435@nixpkgs.nixlore.dev>
References: <574435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574435/commits/364a83cad9f20898d5b3c3effb6e898c07195f1e
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini CLI (gemini-2.5-pro)
---
 pkgs/by-name/ov/ovn/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ov/ovn/package.nix b/pkgs/by-name/ov/ovn/package.nix
index 72daedd7ac81..2d8ec8b4c73e 100644
--- a/pkgs/by-name/ov/ovn/package.nix
+++ b/pkgs/by-name/ov/ovn/package.nix
@@ -3,6 +3,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   autoreconfHook,
   libbpf,
   libcap_ng,
@@ -49,6 +50,15 @@ stdenv.mkDerivation (finalAttrs: {
     "tools"
   ];
 
+  patches = [
+    # tests: Make localnet loopback IGMP report scapy 2.8 safe.
+    # TODO: remove on next update
+    (fetchpatch {
+      url = "https://github.com/ovn-org/ovn/commit/fb3dbe3d9fb0c4e46874480b6ad30b4014b24b03.patch";
+      hash = "sha256-C3nucwyyouMY+CcfZQJrwIlpqq9Oh6vwuxKDKHnsQBA=";
+    })
+  ];
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
