From: "yaaaarn" <30006414+yaaaarn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jewfetch: init at 0-unstable-2026-06-13
Date: Sat, 13 Jun 2026 21:15:02 +0000
Message-ID: <531475.patch.380a80a7ca6d@nixpkgs.nixlore.dev>
In-Reply-To: <531475@nixpkgs.nixlore.dev>
References: <531475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531475/commits/380a80a7ca6d0ba865f7f4817e91bfe78c94b830
X-GitHub-Login: yaaaarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jewfetch/package.nix | 34 ++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/je/jewfetch/package.nix

diff --git a/pkgs/by-name/je/jewfetch/package.nix b/pkgs/by-name/je/jewfetch/package.nix
new file mode 100644
index 000000000000..bff3e327acf5
--- /dev/null
+++ b/pkgs/by-name/je/jewfetch/package.nix
@@ -0,0 +1,34 @@
+{
+  rustPlatform,
+  fetchFromGitHub,
+  lib,
+}:
+rustPlatform.buildRustPackage {
+  pname = "jewfetch";
+  version = "0-unstable-2026-06-13";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "salandarman";
+    repo = "jewfetch";
+    rev = "5993815858deeb522171f12f15b9fbd3638c293b";
+    hash = "sha256-bC2hFqbEbv4Eak8vMRkoeQVr5XXvb4f6cPSdMHxK39o=";
+  };
+
+  cargoHash = "sha256-jKGIQ3cBCMHNZ0j9HzwG2t3gQ6grFIhqU1TwUcJSIaQ=";
+
+  postInstall = ''
+    mkdir -p $out/share/jewfetch
+    cp src/config.json $out/share/jewfetch/
+  '';
+
+  meta = {
+    description = "A fetch tool developed for jews";
+    homepage = "https://github.com/salandarman/jewfetch";
+    mainProgram = "jewfetch";
+    license = lib.licenses.unfree;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ yarn ];
+  };
+}
