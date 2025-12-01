From: "Brandon Bennett" <bbennett@coreweave.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] starship-jj: init at 0.7.0
Date: Mon, 01 Dec 2025 17:48:15 +0000
Message-ID: <466889.patch.c560c39f9492@nixpkgs.nixlore.dev>
In-Reply-To: <466889@nixpkgs.nixlore.dev>
References: <466889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466889/commits/c560c39f949286b35cb4869e2ec1e3079ddc42bc
X-GitHub-Login: nemith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

starship-jj is a plugin to the starship prompt utility to add some advanced support for the jujutsu VCS tool.

https://gitlab.com/lanastara_foss/starship-jj
---
 pkgs/by-name/st/starship-jj/package.nix | 29 +++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/st/starship-jj/package.nix

diff --git a/pkgs/by-name/st/starship-jj/package.nix b/pkgs/by-name/st/starship-jj/package.nix
new file mode 100644
index 000000000000..188935d6e00c
--- /dev/null
+++ b/pkgs/by-name/st/starship-jj/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  fetchCrate,
+  rustPlatform,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "starship-jj";
+  version = "0.7.0";
+
+  src = fetchCrate {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-oisz3V3UDHvmvbA7+t5j7waN9NykMUWGOpEB5EkmYew=";
+  };
+
+  cargoHash = "sha256-NNeovW27YSK/fO2DjAsJqBvebd43usCw7ni47cgTth8=";
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Starship plugin for jj";
+    homepage = "https://gitlab.com/lanastara_foss/starship-jj";
+    changelog = "https://gitlab.com/lanastara_foss/starship-jj/-/blob/${finalAttrs.version}/CHANGELOG.md";
+    maintainers = with lib.maintainers; [
+      nemith
+    ];
+    license = lib.licenses.mit;
+    mainProgram = "starship-jj";
+  };
+})
