From: "prateekrajgautam" <prateekrajgautam@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] add wordcraft by getcraftapps
Date: Sat, 17 Oct 2026 18:11:14 +0000
Message-ID: <575346.patch.2baa32550301@nixpkgs.nixlore.dev>
In-Reply-To: <575346@nixpkgs.nixlore.dev>
References: <575346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575346/commits/2baa32550301c81a1eac9b93dc49a3fd722e9053
X-GitHub-Login: prateekrajgautam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wordcraft/package.nix | 30 +++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/wo/wordcraft/package.nix

diff --git a/pkgs/by-name/wo/wordcraft/package.nix b/pkgs/by-name/wo/wordcraft/package.nix
new file mode 100644
index 000000000000..d574ca79c2cf
--- /dev/null
+++ b/pkgs/by-name/wo/wordcraft/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+}:
+
+let
+  pname = "wordcraft";
+  version = "2026.10.09-a300702";
+
+  # Download the prebuilt Linux AppImage.
+  src = fetchurl {
+    url = "https://github.com/storytold/wordcraft/releases/download/v0.5.0/wordcraft-0.5.0-linux-x86_64.AppImage";
+    hash = "sha256-lHfqkt2e3yq5dL3jJZWEWyc3snskx6QGWctdzieydVE=";
+  };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  # Add additional runtime libraries only if the AppImage requires them.
+  extraPkgs = pkgs: [ ];
+
+  meta = {
+    description = "WordCraft desktop application";
+    homepage = "https://github.com/WordCraftTool/wordcraft";
+    license = lib.licenses.agpl3Only;
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "wordcraft";
+  };
+}
