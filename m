From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hittekaart: init at 0.1.0
Date: Sat, 14 Feb 2026 09:27:55 +0000
Message-ID: <490336.patch.59455d695acf@nixpkgs.nixlore.dev>
In-Reply-To: <490336@nixpkgs.nixlore.dev>
References: <490336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490336/commits/59455d695acf6264a6e9ab4f4d926a80677db9c8
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hittekaart/package.nix | 34 ++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/hi/hittekaart/package.nix

diff --git a/pkgs/by-name/hi/hittekaart/package.nix b/pkgs/by-name/hi/hittekaart/package.nix
new file mode 100644
index 000000000000..2320fda4e76d
--- /dev/null
+++ b/pkgs/by-name/hi/hittekaart/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitea,
+  python3,
+  sqlite,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "hittekaart";
+  version = "0.1.0";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "dunj3";
+    repo = "hittekaart";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bog00/pkpTaUtLDfuR9d8yEhDt9mn9YDyF17ojZMM38=";
+  };
+
+  cargoHash = "sha256-Izcgxkl7QdNWYRrz9+nKMlCkEDtqiZTIAnJO/b7ZJKs=";
+
+  nativeBuildInputs = [ python3 ];
+
+  buildInputs = [ sqlite ];
+
+  meta = {
+    description = "Renders heatmaps by reading GPX files and generating OSM overlay tiles";
+    homepage = "https://codeberg.org/dunj3/hittekaart";
+    license = lib.licenses.gpl3Plus;
+    teams = [ lib.teams.geospatial ];
+    mainProgram = "hittekaart";
+  };
+})
