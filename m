From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bzip2_1_1: mark insecure
Date: Tue, 02 Jun 2026 18:03:47 +0000
Message-ID: <527237.patch.9949740ce0d4@nixpkgs.nixlore.dev>
In-Reply-To: <527237@nixpkgs.nixlore.dev>
References: <527237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527237/commits/9949740ce0d49f0a55b2792143306b661fe6e873
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ced25ca9a913c9238668f049d813626393d805e0)
---
 pkgs/tools/compression/bzip2/1_1.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/compression/bzip2/1_1.nix b/pkgs/tools/compression/bzip2/1_1.nix
index d62ad11e3ec4..b61f81480d6b 100644
--- a/pkgs/tools/compression/bzip2/1_1.nix
+++ b/pkgs/tools/compression/bzip2/1_1.nix
@@ -50,5 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
     pkgConfigModules = [ "bz2" ];
     platforms = lib.platforms.all;
     maintainers = [ ];
+    knownVulnerabilities = [
+      "CVE-2026-42250"
+    ];
   };
 })
