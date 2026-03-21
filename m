From: "Bruno Bigras" <24027+bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polyversal-coz-linux-patcher: init at 2.3.0
Date: Sat, 21 Mar 2026 20:22:07 +0000
Message-ID: <502022.patch.86daaf42b97f@nixpkgs.nixlore.dev>
In-Reply-To: <502022@nixpkgs.nixlore.dev>
References: <502022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502022/commits/86daaf42b97f1e7a91f8e4e7751560761a6a42cc
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../polyversal-coz-linux-patcher/package.nix  | 90 +++++++++++++++++++
 1 file changed, 90 insertions(+)
 create mode 100644 pkgs/by-name/po/polyversal-coz-linux-patcher/package.nix

diff --git a/pkgs/by-name/po/polyversal-coz-linux-patcher/package.nix b/pkgs/by-name/po/polyversal-coz-linux-patcher/package.nix
new file mode 100644
index 000000000000..d54c7a585dd8
--- /dev/null
+++ b/pkgs/by-name/po/polyversal-coz-linux-patcher/package.nix
@@ -0,0 +1,90 @@
+{
+  bash,
+  coreutils,
+  curl,
+  fetchFromGitHub,
+  flatpak,
+  gawk,
+  gnugrep,
+  gnused,
+  goss,
+  lib,
+  ncurses,
+  pciutils,
+  resholve,
+  util-linux,
+  zenity,
+}:
+
+resholve.mkDerivation rec {
+  pname = "polyversal-coz-linux-patcher";
+  version = "2.3.0";
+
+  src = fetchFromGitHub {
+    owner = "CommitteeOfZero";
+    repo = "polyversal-coz-linux-patcher";
+    rev = version;
+    hash = "sha256-wdRGnA57VXmySEFJ7Sgt7iYsxso3psh7yeJC+Ru2qF4=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    install -D polyversal $out/bin/polyversal
+  '';
+
+  solutions = {
+    default = {
+      scripts = [ "bin/polyversal" ];
+      interpreter = "${bash}/bin/bash";
+      inputs = [
+        coreutils
+        curl
+        flatpak
+        gawk
+        gnugrep
+        gnused
+        ncurses
+        pciutils
+        util-linux
+        zenity
+      ];
+      keep = {
+        "$all_good" = true;
+        "$copies_fine" = true;
+        "$has_gone_wrong" = true;
+        "$has_steamgrid" = true;
+        "$has_users" = true;
+        "$is_deck" = true;
+        "$is_flatpak" = true;
+        "$is_gui" = true;
+        "$just_installed" = true;
+        "$opt_allow_root" = true;
+        "$opt_debug" = true;
+        "$opt_filelog" = true;
+        "$opt_force_flatpak" = true;
+        "$prev_installed" = true;
+        "$ptx_cmd" = true;
+        "$ptx_winecmd" = true;
+        "$tar_cmd" = true;
+      };
+      execer = [
+        "cannot:${flatpak}/bin/flatpak"
+        "cannot:${zenity}/bin/zenity"
+      ];
+    };
+  };
+
+  meta = {
+    homepage = "https://github.com/CommitteeOfZero/polyversal-coz-linux-patcher";
+    changelog = "https://github.com/CommitteeOfZero/polyversal-coz-linux-patcher/releases/tag/${version}";
+    description = "Automate the process of installing CoZ Steam patches";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      bbigras
+    ];
+    mainProgram = "polyversal";
+  };
+}
