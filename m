From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netdata: fix dontStrip typo
Date: Tue, 14 Jul 2026 19:31:37 +0000
Message-ID: <541918.patch.d8f7f89d99f7@nixpkgs.nixlore.dev>
In-Reply-To: <541918@nixpkgs.nixlore.dev>
References: <541918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541918/commits/d8f7f89d99f767ade41bae9d6a63dbaa13579575
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of the #532401 tracking issue.
---
 pkgs/tools/system/netdata/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
index 1140ae4d7086..9fbfe0938c61 100644
--- a/pkgs/tools/system/netdata/default.nix
+++ b/pkgs/tools/system/netdata/default.nix
@@ -165,7 +165,7 @@ stdenv.mkDerivation (
     # We pick zlib.dev as a simple canary package with pkg-config input.
     disallowedReferences = lib.optional (!withDebug) zlib.dev;
 
-    donStrip = withDebug || withLibbacktrace;
+    dontStrip = withDebug || withLibbacktrace;
     env.NIX_CFLAGS_COMPILE = lib.optionalString withDebug "-O1 -ggdb -DNETDATA_INTERNAL_CHECKS=1";
 
     postInstall = ''
