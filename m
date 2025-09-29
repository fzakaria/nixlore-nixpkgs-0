From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shutdown-or-switch: init at 1.1.3
Date: Mon, 29 Sep 2025 16:40:19 +0000
Message-ID: <447227.patch.ba03269b8d9b@nixpkgs.nixlore.dev>
In-Reply-To: <447227@nixpkgs.nixlore.dev>
References: <447227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447227/commits/ba03269b8d9b32828657045bdd3fef5b7d274655
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/sh/shutdown-or-switch/package.nix | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/sh/shutdown-or-switch/package.nix

diff --git a/pkgs/by-name/sh/shutdown-or-switch/package.nix b/pkgs/by-name/sh/shutdown-or-switch/package.nix
new file mode 100644
index 000000000000..afcfdaa2e0c9
--- /dev/null
+++ b/pkgs/by-name/sh/shutdown-or-switch/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  kdePackages,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  pname = "shutdown-or-switch";
+  version = "1.1.3";
+
+  src = fetchFromGitHub {
+    owner = "Davide-sd";
+    repo = "shutdown_or_switch";
+    tag = "v${version}";
+    hash = "sha256-nCSHYBQcw6Ids/+xwqz2vfn8TaLTUNhP86kMUluMWN0=";
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/plasma/plasmoids/
+    cp -r package $out/share/plasma/plasmoids/org.kde.plasma.shutdownorswitch
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/Davide-sd/shutdown_or_switch";
+    description = "KDE Plasma widget to quickly access the shutdown options or switch user";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ Svenum ];
+    inherit (kdePackages.kwindowsystem.meta) platforms;
+  };
+}
