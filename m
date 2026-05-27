From: "beeb" <703631+beeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swpui: init at 0.8.0
Date: Wed, 27 May 2026 15:17:20 +0000
Message-ID: <524889.patch.942e7b42ce27@nixpkgs.nixlore.dev>
In-Reply-To: <524889@nixpkgs.nixlore.dev>
References: <524889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524889/commits/942e7b42ce27caac7695dd1aed9d9e8b1fc3b333
X-GitHub-Login: beeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swpui/package.nix | 32 +++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/sw/swpui/package.nix

diff --git a/pkgs/by-name/sw/swpui/package.nix b/pkgs/by-name/sw/swpui/package.nix
new file mode 100644
index 000000000000..ed6e1375d4b1
--- /dev/null
+++ b/pkgs/by-name/sw/swpui/package.nix
@@ -0,0 +1,32 @@
+{
+  fetchFromGitHub,
+  lib,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "swpui";
+  version = "0.8.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "beeb";
+    repo = "swpui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-w9JQPSIMQUAUu6wkOH7wZH9ZV8eGSieXHlrppovicjY=";
+  };
+
+  cargoHash = "sha256-JWeUv98zcgVQl1qXqD9wmpu4Dk0Qan0F9ypvcFpRxRM=";
+
+  meta = {
+    description = "TUI utility to search and replace with a focus on ergonomics, speed and case-awareness";
+    homepage = "https://github.com/beeb/swpui";
+    changelog = "https://github.com/beeb/swpui/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ beeb ];
+    mainProgram = "swp";
+  };
+})
