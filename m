From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/22] lib/systems/inspect: partially apply hasPrefix
Date: Mon, 20 Jul 2026 14:35:16 +0000
Message-ID: <543869.patch.d55c01c37dca@nixpkgs.nixlore.dev>
In-Reply-To: <543869@nixpkgs.nixlore.dev>
References: <543869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543869/commits/d55c01c37dcab0fa58e8b4bbb0aa70b3f7b044b4
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/inspect.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index 98b3fc050bc1..9ef67e0ec2cf 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -27,6 +27,8 @@ let
     execFormats
     ;
 
+  hasArmv7Prefix = hasPrefix "armv7";
+
   # Based on lib.attrsets.matchAttrs, but with:
   # - the initial isAttrs assertion removed, since this function is only ever
   # called with attrsets
@@ -137,7 +139,7 @@ rec {
       {
         cpu = { inherit arch; };
       }
-    ) (filter (cpu: hasPrefix "armv7" cpu.arch or "") (attrValues cpuTypes));
+    ) (filter (cpu: cpu ? arch && hasArmv7Prefix cpu.arch) (attrValues cpuTypes));
     isAarch64 = {
       cpu = {
         family = "arm";
