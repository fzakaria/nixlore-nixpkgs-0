From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hotcrp: init at 3.1
Date: Wed, 10 Dec 2025 18:16:54 +0000
Message-ID: <469672.patch.854ea24955fa@nixpkgs.nixlore.dev>
In-Reply-To: <469672@nixpkgs.nixlore.dev>
References: <469672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469672/commits/854ea24955faf94bfdb513b4b6206e0310397e00
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Homepage: https://github.com/kohler/hotcrp

HotCRP is conference review software.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ho/hotcrp/package.nix | 37 ++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ho/hotcrp/package.nix

diff --git a/pkgs/by-name/ho/hotcrp/package.nix b/pkgs/by-name/ho/hotcrp/package.nix
new file mode 100644
index 000000000000..01c778d58aa2
--- /dev/null
+++ b/pkgs/by-name/ho/hotcrp/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  nix-update-script,
+  php,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "hotcrp";
+  version = "3.1";
+
+  src = fetchFromGitHub {
+    owner = "kohler";
+    repo = "hotcrp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qRLC6VJhEjcmHRFViefniE+wUvWbdhV9pP1FQvdjPvU=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+    cp -R . $out
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Conference review software";
+    homepage = "https://read.seas.harvard.edu/~kohler/hotcrp/";
+    downloadPage = "https://github.com/kohler/hotcrp";
+    changelog = "https://github.com/kohler/hotcrp/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.free; # MIT-like custom license
+    platforms = php.meta.platforms;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+  };
+})
