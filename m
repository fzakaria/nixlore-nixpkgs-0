From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rhit: init at 2.0.4
Date: Sat, 21 Nov 2026 11:26:38 +0000
Message-ID: <591246.patch.c8dc4bf2a2d8@nixpkgs.nixlore.dev>
In-Reply-To: <591246@nixpkgs.nixlore.dev>
References: <591246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591246/commits/c8dc4bf2a2d8623c92c987e896810207fe52fb67
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rh/rhit/package.nix | 39 ++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/rh/rhit/package.nix

diff --git a/pkgs/by-name/rh/rhit/package.nix b/pkgs/by-name/rh/rhit/package.nix
new file mode 100644
index 000000000000..29b8f22b4e73
--- /dev/null
+++ b/pkgs/by-name/rh/rhit/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rhit";
+  version = "2.0.4";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Canop";
+    repo = "rhit";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JPEtATa57/ODYTbandGQkDdE8yBAGu6uXXuGEMaVg58=";
+  };
+
+  cargoHash = "sha256-CfjZK9CqZC45rk0Gucl0K7El6QOOt2/DRv1gQK/QJx4=";
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://dystroy.org/rhit/";
+    description = "Nginx log explorer";
+    changelog = "https://github.com/Canop/rhit/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ Cameo007 ];
+    mainProgram = "rhit";
+  };
+})
