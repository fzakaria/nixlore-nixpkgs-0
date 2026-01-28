From: "emily-lavender" <emily@foggy.city>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] deps-fnl: init at 0.2.5
Date: Wed, 28 Jan 2026 18:25:18 +0000
Message-ID: <484809.patch.492dc3645108@nixpkgs.nixlore.dev>
In-Reply-To: <484809@nixpkgs.nixlore.dev>
References: <484809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484809/commits/492dc3645108df3e5f6fb21294e9178c55f69a9a
X-GitHub-Login: emily-lavender
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deps-fnl/package.nix | 43 ++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/de/deps-fnl/package.nix

diff --git a/pkgs/by-name/de/deps-fnl/package.nix b/pkgs/by-name/de/deps-fnl/package.nix
new file mode 100644
index 000000000000..3bb25de12b6a
--- /dev/null
+++ b/pkgs/by-name/de/deps-fnl/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  fetchFromGitLab,
+  stdenv,
+  luaPackages,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "deps.fnl";
+  version = "0.2.5";
+
+  src = fetchFromGitLab {
+    owner = "andreyorst";
+    repo = "deps.fnl";
+    tag = version;
+    hash = "sha256-gUqi0g7myWTbjILN4RQqbeeaSYcg0oVJYNO0Gv9XzNY=";
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    # deps requires argv0 to be fennel as an executable lua script
+    # skipping the luarocks wrapper is fine here
+    fennelLua=$(echo ${luaPackages.fennel}/fennel*/fennel/*/bin/fennel)
+    substitute deps $out/bin/deps \
+      --replace-fail '#!/usr/bin/env fennel' "#!$fennelLua"
+    chmod +x $out/bin/deps
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Dependency and PATH manager for Fennel";
+    homepage = "https://gitlab.com/andreyorst/deps.fnl";
+    license = lib.licenses.mit;
+    mainProgram = "deps";
+    maintainers = with lib.maintainers; [ emily-lavender ];
+    platforms = lib.platforms.all;
+  };
+}
