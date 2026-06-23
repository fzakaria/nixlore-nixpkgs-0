From: "max" <max.moverley7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zennotes: init at 2.5.0
Date: Tue, 23 Jun 2026 11:25:12 +0000
Message-ID: <534552.patch.22d94237746b@nixpkgs.nixlore.dev>
In-Reply-To: <534552@nixpkgs.nixlore.dev>
References: <534552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534552/commits/22d94237746bb51036f32be3382bf92268731910
X-GitHub-Login: maxwellalexander1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/editors/zennotes/default.nix | 20 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/applications/editors/zennotes/default.nix

diff --git a/pkgs/applications/editors/zennotes/default.nix b/pkgs/applications/editors/zennotes/default.nix
new file mode 100644
index 000000000000..5bcb98d96716
--- /dev/null
+++ b/pkgs/applications/editors/zennotes/default.nix
@@ -0,0 +1,20 @@
+{ lib, appimageTools, fetchurl }:
+
+appimageTools.wrapType2 {
+  pname = "zennotes";
+  version = "2.5.0";
+
+  src = fetchurl {
+    url = "https://github.com/ZenNotes/zennotes/releases/download/v2.5.0/ZenNotes-2.5.0-linux-x86_64.AppImage";
+    hash = "sha256-ikXfCxLtz2zicmJeie3Jp6X6hVsE2b9PHc3Rjv3o+0k=";
+  };
+
+  meta = with lib; {
+    description = "ZenNotes markdown note-taking application";
+    homepage = "https://zennotes.org";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "zennotes";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bff44351dd14..e77ddf803e38 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3134,6 +3134,8 @@ with pkgs;
     nvidiaSupport = true;
   };
 
+  zennotes = callPackage ../applications/editors/zennotes { };
+
   zellijPlugins = recurseIntoAttrs (callPackage ../by-name/ze/zellij/plugins { });
 
   zstd = callPackage ../tools/compression/zstd {
