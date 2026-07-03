From: "ash" <x-hv2j5m@keysmash.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] capacities: add updateScript
Date: Fri, 03 Jul 2026 21:49:40 +0000
Message-ID: <538246.patch.7e7cf819dcf2@nixpkgs.nixlore.dev>
In-Reply-To: <538246@nixpkgs.nixlore.dev>
References: <538246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538246/commits/7e7cf819dcf22f8cdc6cc04bbf717be5e1eacca2
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/capacities/package.nix  | 10 +++----
 pkgs/by-name/ca/capacities/update.py    | 35 +++++++++++++++++++++++++
 pkgs/by-name/ca/capacities/version.json |  5 ++++
 3 files changed, 45 insertions(+), 5 deletions(-)
 create mode 100755 pkgs/by-name/ca/capacities/update.py
 create mode 100644 pkgs/by-name/ca/capacities/version.json

diff --git a/pkgs/by-name/ca/capacities/package.nix b/pkgs/by-name/ca/capacities/package.nix
index 5825a237c048..2d6b69c385ee 100644
--- a/pkgs/by-name/ca/capacities/package.nix
+++ b/pkgs/by-name/ca/capacities/package.nix
@@ -6,13 +6,11 @@
   lib,
 }:
 let
+  inherit (lib.importJSON ./version.json) version url sha256;
+
   pname = "capacities";
-  version = "1.65.13";
 
-  src = fetchurl {
-    url = "https://web.archive.org/web/20260518194627/https://2vks4.upcloudobjects.com/capacities-desktop-app/Capacities-1.65.13.AppImage";
-    hash = "sha256-ATiX1h9hXmKMFtY6OEyZEoJ/SxJGgbj5/QZwFF1sfFQ=";
-  };
+  src = fetchurl { inherit url sha256; };
 
   appimageContents = appimageTools.extract {
     inherit
@@ -56,6 +54,8 @@ appimageTools.wrapType2 {
     fi
   '';
 
+  passthru.updateScript = ./update.py;
+
   meta = {
     description = "Calm place to make sense of the world and create amazing things";
     homepage = "https://capacities.io/";
diff --git a/pkgs/by-name/ca/capacities/update.py b/pkgs/by-name/ca/capacities/update.py
new file mode 100755
index 000000000000..3e150dfcf672
--- /dev/null
+++ b/pkgs/by-name/ca/capacities/update.py
@@ -0,0 +1,35 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i python3 -p "python3.withPackages (p: [ p.waybackpy p.requests ])"
+
+from pathlib import Path
+import json
+import subprocess
+
+import requests
+import waybackpy
+
+# Upstream doesn't provide persistent versioned URLs so we put the download link in Wayback Machine to preserve it.
+
+user_agent = "nixpkgs-update-capacities/1 https://github.com/NixOS/nixpkgs"
+
+session = requests.Session()
+session.headers["User-Agent"] = user_agent
+
+response = session.get("https://repology.org/api/v1/project/capacities").json()
+latest_version = max(item["version"] for item in response)
+
+# the wayback machine may take some time to respond to our save request, so we fetch upstream's version here instead of trying to fetch directly from wayback machine.
+print("Prefetching...")
+upstream_url = f"https://2vks4.upcloudobjects.com/capacities-desktop-app/Capacities-{latest_version}.AppImage"
+sha256, unpack_path = subprocess.check_output(["nix-prefetch-url", "--print-path", upstream_url], universal_newlines=True).split("\n")[:2]
+
+print(f"Archiving version {latest_version}...")
+save_api = waybackpy.WaybackMachineSaveAPI(upstream_url, user_agent)
+saved_url = save_api.save()
+
+print("Writing version.json...")
+(Path(__file__).parent / "version.json").write_text(json.dumps({
+  "url": saved_url,
+  "sha256": sha256,
+  "version": latest_version,
+}, indent=2) + "\n")
diff --git a/pkgs/by-name/ca/capacities/version.json b/pkgs/by-name/ca/capacities/version.json
new file mode 100644
index 000000000000..21102029f82a
--- /dev/null
+++ b/pkgs/by-name/ca/capacities/version.json
@@ -0,0 +1,5 @@
+{
+  "url": "https://web.archive.org/web/20260518194627/https://2vks4.upcloudobjects.com/capacities-desktop-app/Capacities-1.65.13.AppImage",
+  "sha256": "sha256-ATiX1h9hXmKMFtY6OEyZEoJ/SxJGgbj5/QZwFF1sfFQ=",
+  "version": "1.65.13"
+}
