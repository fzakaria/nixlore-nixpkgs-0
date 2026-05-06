From: "shutdaun" <rostics@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] tcprelay: v0.1.0 -> v0.1.1, add UDP support, short flags
Date: Wed, 06 May 2026 19:36:45 +0000
Message-ID: <517418.patch.a091b70307cb@nixpkgs.nixlore.dev>
In-Reply-To: <517418@nixpkgs.nixlore.dev>
References: <517418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517418/commits/a091b70307cb0846de5dabce8d41a49f317e60ec
X-GitHub-Login: shutdaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tc/tcprelay/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/tc/tcprelay/package.nix b/pkgs/by-name/tc/tcprelay/package.nix
index 74a37387e02f..057ea6afa290 100644
--- a/pkgs/by-name/tc/tcprelay/package.nix
+++ b/pkgs/by-name/tc/tcprelay/package.nix
@@ -6,25 +6,25 @@
 
 buildGoModule (finalAttrs: {
   pname = "tcprelay";
-  version = "0.1.0";
+  version = "0.1.1";
 
   src = fetchFromGitLab {
     owner = "overhead";
     repo = "tcp-relay";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GmYIkUBPjxKDhVlrEIFX3s0DacIoOtQWM67gkXV1H/Q=";
+    hash = "sha256-EL189n/amPoW+8IFkyvLQJk+mTslGTOc6TNJJFRTgoo=";
   };
 
   vendorHash = null;
   __structuredAttrs = true;
 
-  meta = with lib; {
+  meta = {
     description = "TCP traffic relay written in Go";
     homepage = "https://gitlab.com/overhead/tcp-relay";
     changelog = "https://gitlab.com/overhead/tcp-relay/-/blob/main/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ shutdaun ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ shutdaun ];
     mainProgram = "tcp-relay";
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
   };
 })
