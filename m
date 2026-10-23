From: "Sebastian Kowalak" <contact+nix@skowalak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vale: 3.17.1 -> 3.25.1
Date: Fri, 23 Oct 2026 13:33:03 +0000
Message-ID: <577865.patch.0d63d61f53be@nixpkgs.nixlore.dev>
In-Reply-To: <577865@nixpkgs.nixlore.dev>
References: <577865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577865/commits/0d63d61f53bee61384fa17b286f0902cd89ab5c2
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vale/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/va/vale/package.nix b/pkgs/by-name/va/vale/package.nix
index cf71691e09fa..e47fe7819027 100644
--- a/pkgs/by-name/va/vale/package.nix
+++ b/pkgs/by-name/va/vale/package.nix
@@ -10,7 +10,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "vale";
-  version = "3.17.1";
+  version = "3.25.1";
 
   subPackages = [ "cmd/vale" ];
 
@@ -18,10 +18,13 @@ buildGoModule (finalAttrs: {
     owner = "vale-cli";
     repo = "vale";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KSfbqQRv7sLmTHXuyGiG2mUV3g1JByOy3al5wP4JJVg=";
+    hash = "sha256-Ko+7JkwtnHmNdaeAq0LOjJMrUptbvOzDtGHET9xYSvE=";
   };
 
-  vendorHash = "sha256-K7cdb+Qgs6zml+q0PMqsFBK4SDLV2s0Kda8XmV3nZ50=";
+  # go mod vendor prunes go-tree-sitter/php/tree_sitter/ because it is
+  # headers-only. see https://github.com/golang/go/issues/26366
+  proxyVendor = true;
+  vendorHash = "sha256-cuSjULIbb7JtP0CkX4eFm9RChi3nQW46k5Ik9DyGYKk=";
 
   ldflags = [
     "-s"
@@ -58,7 +61,7 @@ buildGoModule (finalAttrs: {
       ```
     '';
     homepage = "https://vale.sh/";
-    changelog = "https://github.com/vale-cli/vale/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/vale-cli/vale/releases/tag/${finalAttrs.src.tag}";
     mainProgram = "vale";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ pbsds ];
