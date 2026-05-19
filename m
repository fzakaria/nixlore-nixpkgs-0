From: "Vinicius Deolindo" <git@vini.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reflex-app: init at 2.0
Date: Tue, 19 May 2026 00:49:47 +0000
Message-ID: <521775.patch.af53f150f6b3@nixpkgs.nixlore.dev>
In-Reply-To: <521775@nixpkgs.nixlore.dev>
References: <521775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521775/commits/af53f150f6b3c53094dc33264cf169b47e30b723
X-GitHub-Login: iniw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reflex-app/package.nix | 41 ++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/re/reflex-app/package.nix

diff --git a/pkgs/by-name/re/reflex-app/package.nix b/pkgs/by-name/re/reflex-app/package.nix
new file mode 100644
index 000000000000..2a166e14e9cb
--- /dev/null
+++ b/pkgs/by-name/re/reflex-app/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "reflex-app";
+  version = "2.0";
+
+  src = fetchurl {
+    url = "https://stuntsoftware.com/download/reflex_${finalAttrs.version}.zip";
+    hash = "sha256-2CfNMs9zDFyFgrIAuh37bB3wPjDDrGsyyFY65n0CtIk=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ unzip ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications"
+    cp -R Reflex.app "$out/Applications"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Media key forwarder for Music and Spotify";
+    homepage = "https://stuntsoftware.com/reflex/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ iniw ];
+    platforms = lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
