From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] eternal-terminal: reduce tarball size by unvendoring
Date: Fri, 02 Oct 2026 14:05:32 +0000
Message-ID: <569461.patch.4b97dd33ace5@nixpkgs.nixlore.dev>
In-Reply-To: <569461@nixpkgs.nixlore.dev>
References: <569461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569461/commits/4b97dd33ace530cd84261b237467cdcb1a74a653
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/eternal-terminal/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/et/eternal-terminal/package.nix b/pkgs/by-name/et/eternal-terminal/package.nix
index ab07fc292512..dcb6652a2840 100644
--- a/pkgs/by-name/et/eternal-terminal/package.nix
+++ b/pkgs/by-name/et/eternal-terminal/package.nix
@@ -62,7 +62,11 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "MisterTea";
     repo = "EternalTerminal";
     tag = "et-v${finalAttrs.version}";
-    hash = "sha256-uZnjtSubTljFlbIZEznfEmNRaUWsuZotRapn0wexkow=";
+    hash = "sha256-m0wIwJC3M+4/xgUuDDPbPcRKnCkjGdSjSWUN5tOaH7k=";
+
+    # Remove vendored dependencies directly to reduce resource consumption:
+    # As of version 7.0.0, unvendoring reduces the source tarball size from 164 MiB to around 2MiB.
+    postCheckout = deleteVendoredDependencies "$out";
   };
 
   __structuredAttrs = true;
@@ -82,6 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
     ./cmake-unvendor-platform-folders.patch
   ];
 
+  # Mirror postCheckout behavior to ensure src can still be overridden by external users if desired.
   postPatch = deleteVendoredDependencies ".";
 
   nativeBuildInputs = [
