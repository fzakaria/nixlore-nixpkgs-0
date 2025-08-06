From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] inspec: remove with lib
Date: Wed, 06 Aug 2025 05:45:22 +0000
Message-ID: <431358.patch.630305f8532a@nixpkgs.nixlore.dev>
In-Reply-To: <431358@nixpkgs.nixlore.dev>
References: <431358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431358/commits/630305f8532a742638b0b0e0aee79f1052c7f073
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: awwpotato <awwpotato@voidq.com>
---
 pkgs/tools/misc/inspec/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/inspec/default.nix b/pkgs/tools/misc/inspec/default.nix
index e020191a3a79..eb3f3c2530ad 100644
--- a/pkgs/tools/misc/inspec/default.nix
+++ b/pkgs/tools/misc/inspec/default.nix
@@ -15,11 +15,11 @@ bundlerApp {
 
   passthru.updateScript = bundlerUpdateScript "inspec";
 
-  meta = with lib; {
+  meta = {
     description = "Inspec is an open-source testing framework for infrastructure with a human- and machine-readable language for specifying compliance, security and policy requirements";
     homepage = "https://inspec.io/";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ dylanmtaylor ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ dylanmtaylor ];
     mainProgram = "inspec";
   };
 }
