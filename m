From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.cut: init at 2.2.0-unstable-2023-11-21
Date: Tue, 06 Jan 2026 22:44:14 +0000
Message-ID: <477579.patch.171d889f2616@nixpkgs.nixlore.dev>
In-Reply-To: <477579@nixpkgs.nixlore.dev>
References: <477579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477579/commits/171d889f2616f4413e183ed3301c218c8e539a5b
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/familyfriendlymikey/mpv-cut
---
 pkgs/by-name/mp/mpv/scripts/cut.nix | 38 +++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/mp/mpv/scripts/cut.nix

diff --git a/pkgs/by-name/mp/mpv/scripts/cut.nix b/pkgs/by-name/mp/mpv/scripts/cut.nix
new file mode 100644
index 000000000000..592afadcb1e5
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/cut.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "mpv-cut";
+  version = "2.2.0-unstable-2023-11-21";
+
+  src = fetchFromGitHub {
+    owner = "familyfriendlymikey";
+    repo = "mpv-cut";
+    rev = "3b18f1161ffb2ff822c88cb97e099772d4b3c26d";
+    hash = "sha256-c4NHJM1qeXXBz8oyGUzS9QiAzRYiNKjmArM1K0Q2Xo0=";
+  };
+
+  dontBuild = true;
+  dontCheck = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 main.lua $out/share/mpv/scripts/cut.lua
+    install -Dm644 utils $out/share/mpv/scripts/cut/utils
+
+    runHook postInstall
+  '';
+
+  passthru.scriptName = "cut.lua";
+
+  meta = with lib; {
+    description = "An mpv plugin for cutting videos incredibly quickly";
+    homepage = "https://github.com/familyfriendlymikey/mpv-cut";
+    license = licenses.unfree; # the repository doesn't have a license
+    maintainers = with maintainers; [ ncfavier ];
+  };
+}
