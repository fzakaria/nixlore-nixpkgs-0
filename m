From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] noMaintainersNorDependents: init
Date: Fri, 12 Jun 2026 23:05:36 +0000
Message-ID: <531180.patch.c328d22d084f@nixpkgs.nixlore.dev>
In-Reply-To: <531180@nixpkgs.nixlore.dev>
References: <531180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531180/commits/c328d22d084f9c577f6f383051667d6ad43579d0
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ddf4677765d6..a73aef6fbcb6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -54,6 +54,14 @@ with pkgs;
   # it's just the plain stdenv.
   stdenv_32bit = lowPrio (if stdenv.hostPlatform.is32bit then stdenv else multiStdenv);
 
+  noMaintainersNorDependents =
+    drv:
+    drv.overrideAttrs (old: {
+      meta = old.meta // {
+        hasNoMaintainersButDependents = false;
+      };
+    });
+
   mkStdenvNoLibs =
     stdenv:
     let
