From: "aaron" <ivnc80ii@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nitrokey-app2: 2.5.2 -> 2.7.1 (#583987)
Date: Mon, 07 Dec 2026 23:14:54 +0000
Message-ID: <598998.patch.829f2c23ef49@nixpkgs.nixlore.dev>
In-Reply-To: <598998@nixpkgs.nixlore.dev>
References: <598998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598998/commits/829f2c23ef4926f6f3d1506c2ab6cc03ee627e15
X-GitHub-Login: aarontrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nitrokey-app2/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nitrokey-app2/package.nix b/pkgs/by-name/ni/nitrokey-app2/package.nix
index fc9b2c6b2f83..7beed7128073 100644
--- a/pkgs/by-name/ni/nitrokey-app2/package.nix
+++ b/pkgs/by-name/ni/nitrokey-app2/package.nix
@@ -17,14 +17,14 @@ in
 
 python3Packages.buildPythonApplication rec {
   pname = "nitrokey-app2";
-  version = "2.5.2";
+  version = "2.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Nitrokey";
     repo = "nitrokey-app2";
     tag = "v${version}";
-    hash = "sha256-HkGdu8A8xpZheO+2NcKkTPXZGln28CnhRQzdpwRUlRE=";
+    hash = "sha256-Q6OWQ1Sb2qM72MYZy85XqcWEbD32sfvgluAaLyDzAEc=";
   };
 
   nativeBuildInputs = [
@@ -56,6 +56,16 @@ python3Packages.buildPythonApplication rec {
     "nitrokeyapp"
   ];
 
+  postPatch = ''
+  substituteInPlace nitrokeyapp/utils.py \
+    --replace-fail \
+      "from nitrokey.trussed import should_default_ccid" \
+      "from nitrokey.trussed import Transport, recommended_transport" \
+    --replace-fail \
+      "return should_default_ccid()" \
+      "return recommended_transport() == Transport.CCID"
+  '';
+
   postInstall = ''
     install -Dm755 meta/com.nitrokey.nitrokey-app2.desktop $out/share/applications/com.nitrokey.nitrokey-app2.desktop
     install -Dm755 meta/nk-app2.png $out/share/icons/hicolor/128x128/apps/com.nitrokey.nitrokey-app2.png
