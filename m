From: "ZariTen" <zariten0@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wonderbrushed: init at 0.45-beta.1
Date: Mon, 03 Aug 2026 14:08:07 +0000
Message-ID: <548833.patch.8f0280942b40@nixpkgs.nixlore.dev>
In-Reply-To: <548833@nixpkgs.nixlore.dev>
References: <548833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548833/commits/8f0280942b4043528c24e590391f2d9185c13805
X-GitHub-Login: ZariTen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wonderbrushed/package.nix | 39 +++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/wo/wonderbrushed/package.nix

diff --git a/pkgs/by-name/wo/wonderbrushed/package.nix b/pkgs/by-name/wo/wonderbrushed/package.nix
new file mode 100644
index 000000000000..b9bdc82170b4
--- /dev/null
+++ b/pkgs/by-name/wo/wonderbrushed/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "wonderbrushed";
+  version = "0.45-beta.1";
+
+  src = fetchFromGitHub {
+    owner = "Bhavneeth-Games";
+    repo = "Wonderbrushed";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-jyXeGFvNxov7NAY9jQp+gnhxBGFUI2dHX0tizlSTCAU=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/icons/Wonderbrushed
+    cp -r * $out/share/icons/Wonderbrushed/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "KDE icon pack featuring colorful, chalky icons";
+    homepage = "https://github.com/Bhavneeth-Games/Wonderbrushed";
+    license = lib.licenses.cc-by-sa-40;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ ZariTen ];
+  };
+})
