From: "TutchMe" <hoooper10@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] elegant-grub2-themes: init at 0-unstable-2025-09-13
Date: Tue, 09 Dec 2025 22:33:58 +0000
Message-ID: <469429.patch.1eabbd6aa42e@nixpkgs.nixlore.dev>
In-Reply-To: <469429@nixpkgs.nixlore.dev>
References: <469429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469429/commits/1eabbd6aa42eabc3097544c2d162973b571c7226
X-GitHub-Login: TutchMe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../el/elegant-grub2-themes/package.nix       | 79 +++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/el/elegant-grub2-themes/package.nix

diff --git a/pkgs/by-name/el/elegant-grub2-themes/package.nix b/pkgs/by-name/el/elegant-grub2-themes/package.nix
new file mode 100644
index 000000000000..e49546ef80f9
--- /dev/null
+++ b/pkgs/by-name/el/elegant-grub2-themes/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  backgroundVariants ? [ "forest" ],
+  styleVariants ? [ "window" ],
+  sideVariants ? [ "left" ],
+  colorVariants ? [ "dark" ],
+  screenVariants ? "1080p",
+  logoVariants ? "default",
+}:
+
+let
+  pname = "elegant-grub2-themes";
+  single = x: lib.optional (x != null) x;
+in
+lib.checkListOfEnum "${pname}: backgroundVariants" [ "forest" "mojave" "mountain" "wave" ]
+  backgroundVariants
+  lib.checkListOfEnum
+  "${pname}: styleVariants"
+  [ "window" "float" "sharp" "blur" ]
+  styleVariants
+  lib.checkListOfEnum
+  "${pname}: sideVariants"
+  [ "left" "right" ]
+  sideVariants
+  lib.checkListOfEnum
+  "${pname}: colorVariants"
+  [ "dark" "light" ]
+  colorVariants
+  lib.checkListOfEnum
+  "${pname}: screenVariants"
+  [ "1080p" "2k" "4k" ]
+  (single screenVariants)
+  lib.checkListOfEnum
+  "${pname}: logoVariants"
+  [ "default" "system" ]
+  (single logoVariants)
+
+  stdenvNoCC.mkDerivation
+  {
+    inherit pname;
+    version = "0-unstable-2025-09-13";
+
+    src = fetchFromGitHub {
+      owner = "vinceliuice";
+      repo = "Elegant-grub2-themes";
+      rev = "92cdac334cf7bc5c1d68c2fbb266164653b4b502";
+      hash = "sha256-fbZLWHxnLBrqBrS2MnM2G08HgEM2dmZvitiCERie0Cc=";
+    };
+
+    postPatch = ''
+      find -name "*.sh" -print0 | while IFS= read -r -d ''' file; do
+        patchShebangs "$file"
+      done
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+        ./generate.sh --dest $out/grub/themes \
+        --theme ${toString backgroundVariants} \
+        --type ${toString styleVariants} \
+        --side ${toString sideVariants} \
+        --color ${toString colorVariants} \
+        --screen ${toString screenVariants} \
+        --logo ${toString logoVariants}
+
+      runHook postInstall
+    '';
+
+    meta = with lib; {
+      description = "Elegant grub2 themes for all linux systems";
+      homepage = "https://github.com/vinceliuice/Elegant-grub2-themes";
+      license = licenses.gpl3Only;
+      maintainers = [ ];
+      platforms = lib.platforms.linux;
+    };
+  }
