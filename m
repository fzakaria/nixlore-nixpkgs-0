From: "Jan-Niklas Burfeind" <git@aiyionpri.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] threadcat: init at 0.1.2
Date: Sat, 06 Jun 2026 12:03:15 +0000
Message-ID: <528771.patch.2fef72642d7e@nixpkgs.nixlore.dev>
In-Reply-To: <528771@nixpkgs.nixlore.dev>
References: <528771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528771/commits/2fef72642d7eb105061c65d971f4c4f48bd49699
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ae6a1c5699f55f627f88bddd5dd55768326b966e)
---
 pkgs/by-name/th/threadcat/package.nix | 32 +++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/th/threadcat/package.nix

diff --git a/pkgs/by-name/th/threadcat/package.nix b/pkgs/by-name/th/threadcat/package.nix
new file mode 100644
index 000000000000..ad8e86a238c9
--- /dev/null
+++ b/pkgs/by-name/th/threadcat/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromCodeberg,
+  nix-update-script,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "threadcat";
+  version = "0.1.2";
+
+  src = fetchFromCodeberg {
+    owner = "blinry";
+    repo = "threadcat";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AbdxEgnUM5iqFTKrMK2FnFWvELk46PEEWSVAlv1MBzQ=";
+  };
+
+  cargoHash = "sha256-F46gEUWcKl1nFS1faXeWJLV0lmCrJhBN3XpOiTcGXEc=";
+
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Converts a Mastodon thread to Markdown, and downloads all contained media files";
+    homepage = "https://codeberg.org/blinry/threadcat";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.aiyion ];
+    mainProgram = "threadcat";
+  };
+})
