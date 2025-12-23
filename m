From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] chartdb: init at 1.19.0
Date: Tue, 23 Dec 2025 01:39:20 +0000
Message-ID: <473469.patch.a7146ac67053@nixpkgs.nixlore.dev>
In-Reply-To: <473469@nixpkgs.nixlore.dev>
References: <473469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473469/commits/a7146ac670534434b392fb02878d02c23a66ec3f
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chartdb/package.nix | 49 +++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/ch/chartdb/package.nix

diff --git a/pkgs/by-name/ch/chartdb/package.nix b/pkgs/by-name/ch/chartdb/package.nix
new file mode 100644
index 000000000000..da6ad2ad4f1d
--- /dev/null
+++ b/pkgs/by-name/ch/chartdb/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nodejs_24,
+}:
+let
+  name = "chartdb";
+  version = "1.19.0"; # https://github.com/chartdb/chartdb/releases
+in
+buildNpmPackage {
+  pname = name;
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = name;
+    repo = name;
+    rev = "v${version}";
+    hash = "sha256-vRnxvX86K0Nm+h/jWN1YRJXknYsq3nBhpxRA12m9kfU=";
+  };
+
+  nodejs = nodejs_24; # https://github.com/chartdb/chartdb/blob/fb19a7ac2f8e5270c1c1dfdc0e32e5004327bc68/package.json#L88
+
+  npmDepsHash = "sha256-7W8s+8wkw4ULmrs3dO7+HZcrQh9szU5TeMPbJGHq3Lo=";
+
+  NODE_OPTIONS = "--max-old-space-size=4096"; # Increase heap size to prevent OOM during the Vite build/minification phase
+
+  VITE_HIDE_CHARTDB_CLOUD = "true"; # See https://github.com/search?type=code&q=repo:chartdb/chartdb+HIDE_CHARTDB_CLOUD
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/${name}
+    cp -r dist/* $out/share/${name}
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Open-source database diagrams editor";
+    longDescription = "Database diagrams editor that allows you to visualize and design your DB with a single query";
+    homepage = "https://${name}.io/";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [
+      malix
+    ];
+    platforms = lib.platforms.all;
+  };
+}
