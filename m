From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] apl2741-unicode: init at 0-unstable-2022-11-10
Date: Thu, 21 Aug 2025 23:42:11 +0000
Message-ID: <435714.patch.cebb0cd1b458@nixpkgs.nixlore.dev>
In-Reply-To: <435714@nixpkgs.nixlore.dev>
References: <435714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435714/commits/cebb0cd1b458dce41479799cf4501df21a6dc416
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apl2741-unicode/package.nix | 36 +++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ap/apl2741-unicode/package.nix

diff --git a/pkgs/by-name/ap/apl2741-unicode/package.nix b/pkgs/by-name/ap/apl2741-unicode/package.nix
new file mode 100644
index 000000000000..de232f9fd2fe
--- /dev/null
+++ b/pkgs/by-name/ap/apl2741-unicode/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "apl2741-unicode";
+  version = "0-unstable-2022-11-10";
+
+  src = fetchFromGitHub {
+    owner = "abrudz";
+    repo = "APL2741";
+    rev = "1e11efae38e5095bfe49a786b111d563e83dad03";
+    hash = "sha256-/sAO+HL3zGMJZ+5SFHnkHxxevG0nJ7wo1yLTlHqYPkQ=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 -t $out/share/fonts/truetype *.ttf
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "APL font based on Adrian Smith's IBM Selectric APL2741 golf-ball font";
+    license = lib.licenses.unlicense;
+    homepage = "https://abrudz.github.io/APL2741/";
+    maintainers = [ lib.maintainers.sternenseemann ];
+    platforms = lib.platforms.all;
+  };
+}
