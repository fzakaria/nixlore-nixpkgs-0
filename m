From: "blokyk" <courvoisier.zoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] glasgow,mcy: use getExe to get yosy bin path
Date: Sat, 20 Dec 2025 01:20:47 +0000
Message-ID: <472565.patch.d47b68971197@nixpkgs.nixlore.dev>
In-Reply-To: <472565@nixpkgs.nixlore.dev>
References: <472565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472565/commits/d47b689711978eb1a29ddcf55e9bd711cf981bcb
X-GitHub-Login: blokyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glasgow/package.nix | 2 +-
 pkgs/by-name/mc/mcy/package.nix     | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/glasgow/package.nix b/pkgs/by-name/gl/glasgow/package.nix
index 56133af24a68..a84b81799ce0 100644
--- a/pkgs/by-name/gl/glasgow/package.nix
+++ b/pkgs/by-name/gl/glasgow/package.nix
@@ -99,7 +99,7 @@ python3.pkgs.buildPythonApplication rec {
   makeWrapperArgs = [
     "--set"
     "YOSYS"
-    "${yosys}/bin/yosys"
+    (lib.getExe yosys)
     "--set"
     "ICEPACK"
     "${icestorm}/bin/icepack"
diff --git a/pkgs/by-name/mc/mcy/package.nix b/pkgs/by-name/mc/mcy/package.nix
index e2d6031e9b4e..e54d9a44788e 100644
--- a/pkgs/by-name/mc/mcy/package.nix
+++ b/pkgs/by-name/mc/mcy/package.nix
@@ -26,13 +26,13 @@ stdenv.mkDerivation {
     patchShebangs .
 
     substituteInPlace mcy.py \
-      --replace yosys '${yosys}/bin/yosys' \
+      --replace yosys '${lib.getExe yosys}' \
       --replace 'os.execvp("mcy-dash"' "os.execvp(\"$out/bin/mcy-dash\""
     substituteInPlace mcy-dash.py \
       --replace 'app.run(debug=True)' 'app.run(host="0.0.0.0",debug=True)' \
       --replace 'subprocess.Popen(["mcy"' "subprocess.Popen([\"$out/bin/mcy\""
     substituteInPlace scripts/create_mutated.sh \
-      --replace yosys '${yosys}/bin/yosys'
+      --replace yosys '${lib.getExe yosys}'
   '';
 
   # the build needs a bit of work...
