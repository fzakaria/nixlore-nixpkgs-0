From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] openipmi: add ipmi exporter nixos test to passthru.tests
Date: Fri, 18 Sep 2026 03:44:09 +0000
Message-ID: <564427.patch.0cec004e133d@nixpkgs.nixlore.dev>
In-Reply-To: <564427@nixpkgs.nixlore.dev>
References: <564427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564427/commits/0cec004e133d7fe641d21e3c8361fa140c6b0749
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ipmi_sim is now used in prometheus exporter test as metrics provider.
---
 pkgs/by-name/op/openipmi/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/op/openipmi/package.nix b/pkgs/by-name/op/openipmi/package.nix
index d403edc65700..cc3ff64a0062 100644
--- a/pkgs/by-name/op/openipmi/package.nix
+++ b/pkgs/by-name/op/openipmi/package.nix
@@ -8,6 +8,7 @@
   python3,
   readline,
   lib,
+  nixosTests,
   openssl,
 }:
 
@@ -71,6 +72,8 @@ stdenv.mkDerivation (finalAttrs: {
     "man"
   ];
 
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) ipmi; };
+
   meta = {
     homepage = "https://openipmi.sourceforge.io/";
     description = "User-level library that provides a higher-level abstraction of IPMI and generic services";
