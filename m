From: "Madeline Hashcube" <madeline@hashcube.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] delta-icon-theme: init at 2026.08.09+27029645
Date: Sat, 07 Nov 2026 07:43:13 +0000
Message-ID: <584323.patch.22a8041e1855@nixpkgs.nixlore.dev>
In-Reply-To: <584323@nixpkgs.nixlore.dev>
References: <584323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584323/commits/22a8041e185502a971dafe9bda3b94bff2557438
X-GitHub-Login: hashcube-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/delta-icon-theme/package.nix | 55 ++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/de/delta-icon-theme/package.nix

diff --git a/pkgs/by-name/de/delta-icon-theme/package.nix b/pkgs/by-name/de/delta-icon-theme/package.nix
new file mode 100644
index 000000000000..839c85afc60e
--- /dev/null
+++ b/pkgs/by-name/de/delta-icon-theme/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenvNoCC,
+  kdePackages,
+  papirus-icon-theme,
+  adwaita-icon-theme,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "delta-icon-theme";
+  version = "2026.08.09+27029645";
+
+  src = fetchFromGitHub {
+    owner = "Delta-Icons";
+    repo = "linux";
+    tag = finalAttrs.version;
+    hash = "sha256-NyyKWd8oY29J4PKQpF8fiFZKYLCB8WjrzX5p42UT+3A=";
+  };
+
+  propagatedBuildInputs = [
+    kdePackages.breeze-icons
+    adwaita-icon-theme
+    papirus-icon-theme
+  ];
+
+  # breeze-icons propagates qtbase
+  dontWrapQtApps = true;
+
+  dontDropIconThemeCache = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/icons
+    mv Delta* $out/share/icons
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    # taken from the homepage (chopped to avoid referencing "Delta" itself)
+    description = "An open source icon pack made by awesome people";
+    homepage = "https://delta-icons.github.io";
+    # stated in the readme
+    license = lib.licenses.cc-by-nd-40;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      hashcube
+    ];
+  };
+})
