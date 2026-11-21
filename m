From: "Mitchell Skaggs" <skaggsm333@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mediafire_rs: init at 0.2.3
Date: Sat, 21 Nov 2026 20:29:51 +0000
Message-ID: <591453.patch.aff6b7f49fe8@nixpkgs.nixlore.dev>
In-Reply-To: <591453@nixpkgs.nixlore.dev>
References: <591453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591453/commits/aff6b7f49fe8e98980f37f5355d72606ca343c24
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mediafire_rs/package.nix | 47 ++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/me/mediafire_rs/package.nix

diff --git a/pkgs/by-name/me/mediafire_rs/package.nix b/pkgs/by-name/me/mediafire_rs/package.nix
new file mode 100644
index 000000000000..080a4804359e
--- /dev/null
+++ b/pkgs/by-name/me/mediafire_rs/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mediafire_rs";
+  version = "0.2.3";
+
+  src = fetchFromGitHub {
+    owner = "NicKoehler";
+    repo = finalAttrs.pname;
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-21X19KRIWAIJ6AU0a/UJeytIphbN6tQ8Q0+Kx9QnefQ=";
+  };
+
+  __structuredAttrs = true;
+
+  cargoHash = "sha256-DenxW5MuK8uVhD08us+Kthun9jr88+Oc/wI3L7GyqT8=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Bulk MediaFire downloader";
+    homepage = "https://github.com/NicKoehler/mediafire_rs";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ magneticflux- ];
+    platforms = lib.platforms.all;
+    mainProgram = "mdrs";
+  };
+})
