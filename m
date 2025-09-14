From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.skytemple-ssb-emulator: fix build by using pkgs.libpcap
Date: Sun, 14 Sep 2025 05:06:30 +0000
Message-ID: <442812.patch.7dd7cc4d5fa3@nixpkgs.nixlore.dev>
In-Reply-To: <442812@nixpkgs.nixlore.dev>
References: <442812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442812/commits/7dd7cc4d5fa31b8f09f395cf0463d8c0538c7973
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It used to fail with

    Run-time dependency pcap found: NO (tried pkgconfig and config-tool)

    meson.build:15:11: ERROR: Dependency "pcap" not found, tried pkgconfig and config-tool

because python3Packages.libpcap was being used instead.
---
 pkgs/top-level/python-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dac11ca3e051..fa2c0ceea30b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16878,7 +16878,9 @@ self: super: with self; {
 
   skytemple-ssb-debugger = callPackage ../development/python-modules/skytemple-ssb-debugger { };
 
-  skytemple-ssb-emulator = callPackage ../development/python-modules/skytemple-ssb-emulator { };
+  skytemple-ssb-emulator = callPackage ../development/python-modules/skytemple-ssb-emulator {
+    inherit (pkgs) libpcap;
+  };
 
   slack-bolt = callPackage ../development/python-modules/slack-bolt { };
 
