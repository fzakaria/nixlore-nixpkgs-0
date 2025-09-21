From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] terraform-docs: build with CGO_ENABLED=0, strip debug information
Date: Sun, 21 Sep 2025 19:52:34 +0000
Message-ID: <445041.patch.3e4d98de1257@nixpkgs.nixlore.dev>
In-Reply-To: <445041@nixpkgs.nixlore.dev>
References: <445041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445041/commits/3e4d98de12573f2518dd90b6417a47bd6f54430d
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terraform-docs/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/terraform-docs/package.nix b/pkgs/by-name/te/terraform-docs/package.nix
index 5dd27067b76c..05f044413b5f 100644
--- a/pkgs/by-name/te/terraform-docs/package.nix
+++ b/pkgs/by-name/te/terraform-docs/package.nix
@@ -16,12 +16,19 @@ buildGo124Module rec {
   src = fetchFromGitHub {
     owner = "terraform-docs";
     repo = "terraform-docs";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-DiKoYAe7vcNy35ormKHYZcZrGK/MEb6VmcHWPgrbmUg=";
   };
 
   vendorHash = "sha256-ynyYpX41LJxGhf5kF2AULj+VKROjsvTjVPBnqG+JGSg=";
 
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  env.CGO_ENABLED = 0;
+
   excludedPackages = [ "scripts" ];
 
   nativeBuildInputs = [ installShellFiles ];
