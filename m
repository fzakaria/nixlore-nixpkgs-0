From: "Jeffrey Allan" <195243343+jeff-oomu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] macdown-se: init at 1.0.0
Date: Sun, 20 Sep 2026 18:00:22 +0000
Message-ID: <565297.patch.e1e197967211@nixpkgs.nixlore.dev>
In-Reply-To: <565297@nixpkgs.nixlore.dev>
References: <565297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565297/commits/e1e1979672113e8d25286aaf4c9bc34c6cbbc541
X-GitHub-Login: jeff-oomu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/macdown-se/package.nix | 43 ++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/ma/macdown-se/package.nix

diff --git a/pkgs/by-name/ma/macdown-se/package.nix b/pkgs/by-name/ma/macdown-se/package.nix
new file mode 100644
index 000000000000..43acca162b18
--- /dev/null
+++ b/pkgs/by-name/ma/macdown-se/package.nix
@@ -0,0 +1,43 @@
+{ lib
+, stdenvNoCC
+, fetchurl
+, undmg
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "macdown-se";
+  version = "1.0.0";
+
+  src = fetchurl {
+    url = "https://github.com/eldris-io/macdown-se/releases/download/v${version}/MacDown-SE-${version}.dmg";
+    hash = "sha256-gYScYvQnRf9SCtqjA+Da+jg+5qPqfChc0kCAvtrLBjE=";
+  };
+
+  nativeBuildInputs = [ undmg ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out/Applications"
+    cp -r "MacDown SE.app" "$out/Applications/"
+    mkdir -p "$out/bin"
+    ln -s "$out/Applications/MacDown SE.app/Contents/SharedSupport/bin/macdown-se" "$out/bin/macdown-se"
+    ln -s "$out/bin/macdown-se" "$out/bin/macdown"
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Open-source Markdown editor for Apple Silicon";
+    longDescription = ''
+      MacDown SE is the native Apple Silicon continuation of the classic
+      native Markdown editor for macOS, featuring built-in Model Context
+      Protocol (MCP) server integration and AppKit performance.
+    '';
+    homepage = "https://github.com/eldris-io/macdown-se";
+    license = licenses.mit;
+    platforms = [ "aarch64-darwin" ];
+    maintainers = with maintainers; [ ];
+    mainProgram = "macdown-se";
+  };
+}
