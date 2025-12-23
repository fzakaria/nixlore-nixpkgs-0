From: "Carsen Klock" <carsenk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mactop: 0.2.3 -> 2.0.5, migrate to metaspartan/mactop
Date: Tue, 23 Dec 2025 03:59:06 +0000
Message-ID: <473488.patch.1bece00c22b2@nixpkgs.nixlore.dev>
In-Reply-To: <473488@nixpkgs.nixlore.dev>
References: <473488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473488/commits/1bece00c22b2ca621f10a62d2fe96775523f5ff0
X-GitHub-Login: metaspartan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mactop: 0.2.3 -> 2.0.5, migrate to metaspartan/mactop
---
 pkgs/by-name/ma/mactop/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ma/mactop/package.nix b/pkgs/by-name/ma/mactop/package.nix
index 6d984640b4d5..8b37c40da392 100644
--- a/pkgs/by-name/ma/mactop/package.nix
+++ b/pkgs/by-name/ma/mactop/package.nix
@@ -7,16 +7,18 @@
 
 buildGoModule rec {
   pname = "mactop";
-  version = "0.2.3";
+  version = "2.0.5";
 
   src = fetchFromGitHub {
-    owner = "context-labs";
+    owner = "metaspartan";
     repo = "mactop";
     tag = "v${version}";
-    hash = "sha256-xWUCOmNwhxmutY7G+FmxT7mabexuBIcgFzX++zsdnN4=";
+    hash = "sha256-0M3nV3gjsY1vg+uqXbKUAF/8311jc8UJ2UYUFyrRiAo=";
   };
 
-  vendorHash = "sha256-BFvd1jJzGYsI2E6BdFy+BwHOAy7VgblcByV/oRCKORs=";
+  vendorHash = "sha256-nlbifuj4kued8ugawAfd4V6uirkQEZ1yRQXVsF+ZEdc=";
+
+  proxyVendor = true;
 
   ldflags = [
     "-s"
@@ -29,8 +31,8 @@ buildGoModule rec {
 
   meta = {
     description = "Terminal-based monitoring tool 'top' designed to display real-time metrics for Apple Silicon chips";
-    homepage = "https://github.com/context-labs/mactop";
-    changelog = "https://github.com/context-labs/mactop/releases/tag/${src.tag}";
+    homepage = "https://github.com/metaspartan/mactop";
+    changelog = "https://github.com/metaspartan/mactop/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ natsukium ];
     mainProgram = "mactop";
