From: "mike" <hey@mike.ee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] appwrite-cli: init at 15.0.0
Date: Wed, 18 Mar 2026 14:55:46 +0000
Message-ID: <501038.patch.d96e010bb5e5@nixpkgs.nixlore.dev>
In-Reply-To: <501038@nixpkgs.nixlore.dev>
References: <501038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501038/commits/d96e010bb5e58906733963a37eece23e5f35dd2c
X-GitHub-Login: mikeee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Mike Nguyen <hey@mike.ee>
---
 pkgs/by-name/ap/appwrite-cli/package.nix | 31 ++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ap/appwrite-cli/package.nix

diff --git a/pkgs/by-name/ap/appwrite-cli/package.nix b/pkgs/by-name/ap/appwrite-cli/package.nix
new file mode 100644
index 000000000000..2c87e1b67596
--- /dev/null
+++ b/pkgs/by-name/ap/appwrite-cli/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "appwrite-cli";
+  version = "15.0.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "appwrite";
+    repo = "sdk-for-cli";
+    tag = finalAttrs.version;
+    hash = "sha256-fjR6TWKi3lSnZL52tPwrFZ/PYNknQyrfScWsvgAUaas=";
+  };
+
+  npmDepsHash = "sha256-8H0wv6rveRUDIBY6BGc6VuAtEvmjOfX/ODB8P7nozaY=";
+
+  meta = {
+    description = "Official Appwrite CLI";
+    homepage = "https://appwrite.io";
+    changelog = "https://github.com/appwrite/sdk-for-cli/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.bsd3;
+    mainProgram = "appwrite";
+    maintainers = with lib.maintainers; [ mikeee ];
+    platforms = lib.platforms.unix;
+  };
+})
