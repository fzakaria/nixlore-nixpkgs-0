From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enroll: init at 1.2.8
Date: Mon, 28 Sep 2026 09:50:23 +0000
Message-ID: <567818.patch.f89e83b15711@nixpkgs.nixlore.dev>
In-Reply-To: <567818@nixpkgs.nixlore.dev>
References: <567818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567818/commits/f89e83b15711fdd1d0a0ff08b57c77927b2ec4f9
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: Claude Opus 5.5
---
 pkgs/by-name/en/enroll/package.nix | 40 ++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/en/enroll/package.nix

diff --git a/pkgs/by-name/en/enroll/package.nix b/pkgs/by-name/en/enroll/package.nix
new file mode 100644
index 000000000000..dd2bf182e95a
--- /dev/null
+++ b/pkgs/by-name/en/enroll/package.nix
@@ -0,0 +1,40 @@
+{
+  rustPlatform,
+  fetchFromGitHub,
+  libcosmicAppHook,
+  lib,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "enroll";
+  version = "1.2.8";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "cosmic-utils";
+    repo = "enroll";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mzB1BCurNoY0JB4Tx+yR6whzBCplVmQqGKC2vmJbjYI=";
+  };
+  cargoHash = "sha256-WfzSdvU8HoSLrZ3l9n4J/qFaPvcBHYcNlcb7UC080ZE=";
+
+  nativeBuildInputs = [ libcosmicAppHook ];
+
+  # The justfile installs under a mismatched appid case; match the desktop file's Icon= instead.
+  postInstall = ''
+    install -Dm0644 resources/org.cosmic_utils.enroll.desktop -t $out/share/applications
+    install -Dm0644 resources/org.cosmic_utils.enroll.metainfo.xml -t $out/share/metainfo
+    install -Dm0644 resources/icons/hicolor/scalable/apps/enroll.svg \
+      $out/share/icons/hicolor/scalable/apps/org.cosmic_utils.enroll.svg
+  '';
+
+  meta = {
+    description = "Fingerprint enrollment for COSMIC";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ marcusramberg ];
+    homepage = "https://github.com/cosmic-utils/enroll";
+    changelog = "https://github.com/cosmic-utils/enroll/releases/tag/v${finalAttrs.version}";
+    mainProgram = "cosmic-utils-enroll";
+    platforms = lib.platforms.linux;
+  };
+})
