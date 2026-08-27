From: "Subham Roy" <subhamroy.10000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kde-modernclock: init at 0.2.0-unstable-2024-03-07
Date: Thu, 27 Aug 2026 04:44:01 +0000
Message-ID: <556913.patch.70ce253fb8a3@nixpkgs.nixlore.dev>
In-Reply-To: <556913@nixpkgs.nixlore.dev>
References: <556913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556913/commits/70ce253fb8a3438bdd4d48d6d646541ef3d8838f
X-GitHub-Login: SUBHAM-ROY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Modern Clock is a minimal clock/date plasmoid for KDE Plasma 6.
Pure QML — installs package/ to $out/share/plasma/plasmoids.

https://github.com/Prayag2/kde_modernclock

Assisted-by: opencode muse-spark-1.2-contributor-free
---
 pkgs/by-name/kd/kde-modernclock/package.nix | 45 +++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/kd/kde-modernclock/package.nix

diff --git a/pkgs/by-name/kd/kde-modernclock/package.nix b/pkgs/by-name/kd/kde-modernclock/package.nix
new file mode 100644
index 000000000000..6a9578c39711
--- /dev/null
+++ b/pkgs/by-name/kd/kde-modernclock/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "kde-modernclock";
+  version = "0.2.0-unstable-2024-03-07";
+
+  src = fetchFromGitHub {
+    owner = "Prayag2";
+    repo = "kde_modernclock";
+    rev = "5c86f0f23d2646be7e9872fc5e769bdce259af92";
+    hash = "sha256-+FqTNdMbWXp27ZdfcgQvLE+yr2z6KxXbIIPpQTffEIE=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  dontWrapQtApps = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/plasma/plasmoids/com.github.prayag2.modernclock
+    cp -r package/* $out/share/plasma/plasmoids/com.github.prayag2.modernclock/
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=unstable" ];
+  };
+
+  meta = {
+    description = "Modern clock widget for KDE Plasma desktop";
+    homepage = "https://github.com/Prayag2/kde_modernclock";
+    changelog = "https://github.com/Prayag2/kde_modernclock/releases";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ subham-roy ];
+    platforms = lib.platforms.linux;
+  };
+})
