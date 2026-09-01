From: "tylerstyle" <tylerstyle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dfdisk: init at 0.1.2
Date: Tue, 01 Sep 2026 09:00:18 +0000
Message-ID: <558725.patch.fc446d1e7083@nixpkgs.nixlore.dev>
In-Reply-To: <558725@nixpkgs.nixlore.dev>
References: <558725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558725/commits/fc446d1e7083981c27d14aabf4912339329633db
X-GitHub-Login: tylerstyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix    |  6 +++
 pkgs/by-name/df/dfdisk/package.nix | 64 ++++++++++++++++++++++++++++++
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/df/dfdisk/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 464a3039b543..0e2d66f3df86 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -29840,6 +29840,12 @@
     matrix = "@ty:tjll.net";
     name = "Tyler Langlois";
   };
+  tylerstyle = {
+    email = "tylerstyle.de@gmail.com";
+    github = "tylerstyle";
+    githubId = 57803;
+    name = "Ronny Terhuerne";
+  };
   tylervick = {
     email = "nix@tylervick.com";
     github = "tylervick";
diff --git a/pkgs/by-name/df/dfdisk/package.nix b/pkgs/by-name/df/dfdisk/package.nix
new file mode 100644
index 000000000000..115e698f7818
--- /dev/null
+++ b/pkgs/by-name/df/dfdisk/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  makeWrapper,
+  pkg-config,
+  libewf,
+  smartmontools,
+  ddrescue,
+  util-linux,
+  systemd,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "dfdisk";
+  version = "0.1.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "tylerstyle";
+    repo = "dfdisk";
+    rev = "v${version}";
+    hash = "sha256-dvcRwTGB0UsHlv7pUc3GXeYoUXrE49HtRUWs4tJyKX0=";
+  };
+
+  cargoHash = "sha256-sfJxgqm9MHZOC/xpE/8GcMBGKKFQRiWgYWZkN466OyI=";
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+
+  buildInputs = [
+    libewf
+    smartmontools
+    ddrescue
+    util-linux
+    systemd
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/dfdisk \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          libewf
+          smartmontools
+          ddrescue
+          util-linux
+          systemd
+        ]
+      }
+  '';
+
+  meta = with lib; {
+    description = "Modern forensic disk imaging, damaged media rescue and conversion CLI/TUI tool";
+    homepage = "https://github.com/tylerstyle/dfdisk";
+    changelog = "https://github.com/tylerstyle/dfdisk/releases/tag/v${version}";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ tylerstyle ];
+    mainProgram = "dfdisk";
+    platforms = platforms.linux;
+  };
+}
