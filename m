From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] zsync_0_8: init at 0.8.0
Date: Wed, 15 Jul 2026 06:07:31 +0000
Message-ID: <542091.patch.b5895d0af544@nixpkgs.nixlore.dev>
In-Reply-To: <542091@nixpkgs.nixlore.dev>
References: <542091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542091/commits/b5895d0af5447c055a08282d68c51c39192c584f
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsync/0_8.nix   | 39 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/zs/zsync/0_8.nix

diff --git a/pkgs/by-name/zs/zsync/0_8.nix b/pkgs/by-name/zs/zsync/0_8.nix
new file mode 100644
index 000000000000..1dbceb04b3d6
--- /dev/null
+++ b/pkgs/by-name/zs/zsync/0_8.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "zsync";
+  version = "0.8.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "cph6";
+    repo = "zsync";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GZxk0W91CYEi4fdZpzi0vkhexB69Siuk94IGfl/WpP4=";
+  };
+
+  vendorHash = "sha256-CBQpkUb9T5Q1BFMdtKnils6/hidVFT5/MguQu60wnQ4=";
+
+  subPackages = [
+    "cmd/*"
+    "internal/*"
+  ];
+
+  meta = {
+    description = "File distribution system using the rsync algorithm";
+    homepage = "https://github.com/cph6/zsync";
+    changelog = "https://github.com/cph6/zsync/raw/refs/tags/${finalAttrs.src.tag}/NEWS";
+    license = lib.licenses.artistic2;
+    maintainers = with lib.maintainers; [
+      viric
+      ryand56
+    ];
+    platforms = with lib.platforms; all;
+    mainProgram = "zsync";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ff6eb81a671b..ba339d84a179 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3117,6 +3117,8 @@ with pkgs;
 
   zellijPlugins = recurseIntoAttrs (callPackage ../by-name/ze/zellij/plugins { });
 
+  zsync_0_8 = callPackage ../by-name/zs/zsync/0_8.nix { };
+
   zstd = callPackage ../tools/compression/zstd {
     cmake = buildPackages.cmakeMinimal;
   };
