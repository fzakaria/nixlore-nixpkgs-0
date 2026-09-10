From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] databricks-cli: enable __structuredAttrs
Date: Thu, 10 Sep 2026 19:45:47 +0000
Message-ID: <561985.patch.dbb3ac2612ec@nixpkgs.nixlore.dev>
In-Reply-To: <561985@nixpkgs.nixlore.dev>
References: <561985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561985/commits/dbb3ac2612ecaa5a89b17a9e02414c5dcb8f7a71
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/da/databricks-cli/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/da/databricks-cli/package.nix b/pkgs/by-name/da/databricks-cli/package.nix
index a100c657200d..176ee2658471 100644
--- a/pkgs/by-name/da/databricks-cli/package.nix
+++ b/pkgs/by-name/da/databricks-cli/package.nix
@@ -11,10 +11,12 @@ buildGoModule (finalAttrs: {
   pname = "databricks-cli";
   version = "1.16.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "databricks";
     repo = "cli";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-zb+hKKMscCOX4yJBwLmBFln5FFZIiwvZPf/80kP21g4=";
   };
 
