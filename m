From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] lib.systems: return "lib" for libDir on musl
Date: Sat, 05 Dec 2026 16:54:21 +0000
Message-ID: <598019.patch.832592577a2f@nixpkgs.nixlore.dev>
In-Reply-To: <598019@nixpkgs.nixlore.dev>
References: <598019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598019/commits/832592577a2f2edc2c364dc6275c5af61c3bdeb3
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index d83906ae8c99..57a0f006c05a 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -231,7 +231,12 @@ let
         # for this platform normally assume.
         libDir =
           if final.isLinux then
-            if final.isx86_64 || final.isMips64 || final.isPower64 then "lib64" else "lib"
+            if final.isMusl then
+              "lib"
+            else if final.isx86_64 || final.isMips64 || final.isPower64 then
+              "lib64"
+            else
+              "lib"
           else
             null;
         extensions = {
