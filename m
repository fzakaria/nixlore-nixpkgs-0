From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uutils-sed: 0.2.0 -> 0.3.0
Date: Fri, 23 Oct 2026 17:31:49 +0000
Message-ID: <577961.patch.caeb7a747a56@nixpkgs.nixlore.dev>
In-Reply-To: <577961@nixpkgs.nixlore.dev>
References: <577961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577961/commits/caeb7a747a5644cc97aa404fcc5ba48596fadb38
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-sed/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/uu/uutils-sed/package.nix b/pkgs/by-name/uu/uutils-sed/package.nix
index 835c6cba4d30..f54db285dfd0 100644
--- a/pkgs/by-name/uu/uutils-sed/package.nix
+++ b/pkgs/by-name/uu/uutils-sed/package.nix
@@ -6,16 +6,19 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "uutils-sed";
-  version = "0.2.0";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "uutils";
     repo = "sed";
     tag = finalAttrs.version;
-    hash = "sha256-KBeZcVFFoiMblonSvtfA9I9udYj9VP5NtjbcLvhQchM=";
+    hash = "sha256-r7roYjhR//MQ0ZK4YwDIZhtijxJCY1QofJk0rIsYPzA=";
   };
 
-  cargoHash = "sha256-5Zo9IvIAjwzW7QY4YDxUN8+Fudz9xhQiwPMuXZ8wx/A=";
+  cargoHash = "sha256-gcFMYF8effLwMPLVU78f419UFtJz2KGv2gVZw8kOdPI=";
+
+  # Upstream tests assume stderr is not a terminal; some builders attach a pty.
+  env.UUTILS_DIAG = "never";
 
   meta = {
     changelog = "https://github.com/uutils/sed/releases/tag/${finalAttrs.version}";
