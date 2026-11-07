From: "ooonea" <35407790+ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs: enable libunwind for userspace backtraces
Date: Sat, 07 Nov 2026 12:02:50 +0000
Message-ID: <584448.patch.7f5b55a02490@nixpkgs.nixlore.dev>
In-Reply-To: <584448@nixpkgs.nixlore.dev>
References: <584448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584448/commits/7f5b55a024900690300b62f790f60564afb7c27f
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6.1 Terra)
---
 pkgs/os-specific/linux/zfs/generic.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
index d2678594ed09..2d4b1a299063 100644
--- a/pkgs/os-specific/linux/zfs/generic.nix
+++ b/pkgs/os-specific/linux/zfs/generic.nix
@@ -17,6 +17,7 @@ let
       bashNonInteractive,
       zlib,
       libuuid,
+      libunwind,
       python3Packages,
       attr,
       openssl,
@@ -70,6 +71,7 @@ let
         ;
 
       smartmon = smartmontools.override { inherit enableMail; };
+      enableLibunwind = lib.meta.availableOn stdenv.hostPlatform libunwind;
 
       buildKernel = elem configFile [
         "kernel"
@@ -197,6 +199,7 @@ let
           openssl
           curl
         ]
+        ++ optional (buildUser && enableLibunwind) libunwind
         ++ optionals (buildUser && enablePython) [ python3Packages.python ]
         ++ optionals buildPyzfs [
           python3Packages.packaging
@@ -231,6 +234,7 @@ let
         "--localstatedir=/var"
         "--enable-systemd"
         "--enable-pam"
+        (lib.withFeature enableLibunwind "libunwind")
       ]
       ++ optionals buildPyzfs [ "--enable-pyzfs" ]
       ++ optionals buildKernel (
