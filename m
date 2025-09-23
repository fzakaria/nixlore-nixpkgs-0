From: "Patrick Chilton" <chpatrick@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] anyk: set up updateScript
Date: Tue, 23 Sep 2025 04:09:42 +0000
Message-ID: <445405.patch.af4a4ddce906@nixpkgs.nixlore.dev>
In-Reply-To: <445405@nixpkgs.nixlore.dev>
References: <445405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445405/commits/af4a4ddce906e761a35cb6c359ee7f760b5e1d62
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anyk/package.nix |  2 ++
 pkgs/by-name/an/anyk/update.py   | 51 ++++++++++++++++++++++----------
 2 files changed, 38 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/an/anyk/package.nix b/pkgs/by-name/an/anyk/package.nix
index 82c8dc8b8afe..2e2dadadec1d 100644
--- a/pkgs/by-name/an/anyk/package.nix
+++ b/pkgs/by-name/an/anyk/package.nix
@@ -135,6 +135,8 @@ stdenv.mkDerivation {
     ln -s $out/opt/abevjava.png $out/share/icons/anyk.png
   '';
 
+  passthru.updateScript = ./update.py;
+
   meta = with lib; {
     description = "Tool for filling forms for the Hungarian government";
     longDescription = ''
diff --git a/pkgs/by-name/an/anyk/update.py b/pkgs/by-name/an/anyk/update.py
index 665e9fa56a21..a7dbd655f0bf 100755
--- a/pkgs/by-name/an/anyk/update.py
+++ b/pkgs/by-name/an/anyk/update.py
@@ -5,25 +5,46 @@ from pathlib import Path
 import re
 import json
 import waybackpy
+import urllib.request
+import tempfile
+import zipfile
 
-# NAV doesn't provide stable versioned URLs so we put the download link in Wayback Machine to preserve it.
+def check_version(base_path):
+  manifest = (base_path / "META-INF" / "MANIFEST.MF").read_text()
 
-print("Archiving...")
-save_api = waybackpy.WaybackMachineSaveAPI("https://nav.gov.hu/pfile/programFile?path=/nyomtatvanyok/letoltesek/nyomtatvanykitolto_programok/nyomtatvany_apeh/keretprogramok/AbevJava")
+  return re.search("Implementation-Version: (.+)", manifest).group(1)
 
-url = save_api.save()
+nav_url = "https://nav.gov.hu/pfile/programFile?path=/nyomtatvanyok/letoltesek/nyomtatvanykitolto_programok/nyomtatvany_apeh/keretprogramok/AbevJava"
 
-print("Prefetching...")
-sha256, unpack_path = subprocess.check_output(["nix-prefetch-url", "--unpack", "--print-path", "--name", "abevjava", url], universal_newlines=True).split("\n")[:2]
+version_path = Path("pkgs/by-name/an/anyk/version.json")
 
-print("Extracting version...")
-manifest = (Path(unpack_path) / "META-INF" / "MANIFEST.MF").read_text()
+current_version = json.loads(version_path.read_text())["version"]
 
-version = re.search("Implementation-Version: (.+)", manifest).group(1)
+print("Checking latest version...")
+# First, check the version of the latest JAR.
+with tempfile.NamedTemporaryFile() as tmp_jar:
+  urllib.request.urlretrieve(nav_url, tmp_jar.name)
 
-print("Writing version.json...")
-(Path(__file__).parent / "version.json").write_text(json.dumps({
-  "url": url,
-  "sha256": sha256,
-  "version": version,
-}, indent=2) + "\n")
+  with zipfile.ZipFile(tmp_jar) as zip:
+    latest_version = check_version(zipfile.Path(zip))
+
+print(f"Latest version is {latest_version}")
+
+if current_version != latest_version:
+  print(f"Latest version is newer than {current_version}, updating...")
+
+  # NAV doesn't provide stable versioned URLs so we put the download link in Wayback Machine to preserve it.
+  print("Archiving...")
+  save_api = waybackpy.WaybackMachineSaveAPI(nav_url)
+
+  url = save_api.save()
+
+  print("Prefetching...")
+  sha256, unpack_path = subprocess.check_output(["nix-prefetch-url", "--unpack", "--print-path", "--name", "abevjava", url], universal_newlines=True).split("\n")[:2]
+
+  print("Writing version.json...")
+  version_path.write_text(json.dumps({
+    "url": url,
+    "sha256": sha256,
+    "version": check_version(Path(unpack_path)),
+  }, indent=2) + "\n")
