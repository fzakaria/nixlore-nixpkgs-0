From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] proxify: modernize
Date: Sun, 23 Aug 2026 12:43:16 +0000
Message-ID: <555731.patch.6c5e687a6dc3@nixpkgs.nixlore.dev>
In-Reply-To: <555731@nixpkgs.nixlore.dev>
References: <555731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555731/commits/6c5e687a6dc35a9827bd8f0e80458d54e37779ee
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proxify/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/proxify/package.nix b/pkgs/by-name/pr/proxify/package.nix
index ba1a5bcbc2de..1a75db7c5ad2 100644
--- a/pkgs/by-name/pr/proxify/package.nix
+++ b/pkgs/by-name/pr/proxify/package.nix
@@ -8,6 +8,8 @@ buildGoModule (finalAttrs: {
   pname = "proxify";
   version = "0.0.16";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "projectdiscovery";
     repo = "proxify";
@@ -17,6 +19,8 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-7bOnLv2IJ9tysvZm33wBeMHvdSBDg1ii/QXv2n1wqxw=";
 
+  ldflags = [ "-s" ];
+
   meta = {
     description = "Proxy tool for HTTP/HTTPS traffic capture";
     longDescription = ''
@@ -26,7 +30,7 @@ buildGoModule (finalAttrs: {
       domain name) into other tools by simply setting the upstream proxy to proxify.
     '';
     homepage = "https://github.com/projectdiscovery/proxify";
-    changelog = "https://github.com/projectdiscovery/proxify/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/projectdiscovery/proxify/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
