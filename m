From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] lib.systems.inspect.patterns.isAbiElfv2: Update comment to reflect reality
Date: Sun, 22 Feb 2026 18:28:01 +0000
Message-ID: <493090.patch.3dbf1f27bdff@nixpkgs.nixlore.dev>
In-Reply-To: <493090@nixpkgs.nixlore.dev>
References: <493090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493090/commits/3dbf1f27bdff68f51fa956a86db24c3006295bf4
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We switched to gnuabielfv1 being the default.
---
 lib/systems/inspect.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index 0a8e1ac8e702..aad545c3dfa5 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -69,8 +69,8 @@ rec {
         abi = "elfv1";
       };
     };
-    # This ABI is the default in NixOS PowerPC64 BE, but not on mainline GCC,
-    # so it sometimes causes issues in certain packages that makes the wrong
+    # This ABI is not the default when building mainline GCC against glibc,
+    # so it sometimes causes issues in certain packages that make the wrong
     # assumption on the used ABI.
     isAbiElfv2 = [
       {
