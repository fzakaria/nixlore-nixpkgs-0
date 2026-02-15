From: "robert jakub" <rj@project2.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fixed hyprpaper functionality for newer versions
Date: Sun, 15 Feb 2026 11:39:48 +0000
Message-ID: <490637.patch.38e0e875dbf2@nixpkgs.nixlore.dev>
In-Reply-To: <490637@nixpkgs.nixlore.dev>
References: <490637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490637/commits/38e0e875dbf247b340392d9b47db45a4a2684b05
X-GitHub-Login: robertjakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A recent merge into the main branch of Hyprpaper removed its image
preloading/unloading capabilities. This change simply moves those IPC
requests to their own try/catch block so that the wallpaper will still
be changed if they fail.
---
 pkgs/by-name/wa/waypaper/hypr-compat.patch | 24 ++++++++++++++++++++++
 pkgs/by-name/wa/waypaper/package.nix       |  4 ++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/wa/waypaper/hypr-compat.patch

diff --git a/pkgs/by-name/wa/waypaper/hypr-compat.patch b/pkgs/by-name/wa/waypaper/hypr-compat.patch
new file mode 100644
index 000000000000..4c7da96f7c8d
--- /dev/null
+++ b/pkgs/by-name/wa/waypaper/hypr-compat.patch
@@ -0,0 +1,24 @@
+--- a/waypaper/changer.py
++++ b/waypaper/changer.py
+@@ -218,7 +218,20 @@
+             try:
+                 subprocess.check_output(unload_command, encoding="utf-8").strip()
+                 subprocess.check_output(preload_command, encoding="utf-8").strip()
+-                result = subprocess.check_output(wallpaper_command, encoding="utf-8").strip()
++            except Exception:
++                pass
++                # Preloading images with Hyprpaper is currently unavailable due to https://github.com/hyprwm/hyprpaper/pull/288
++                # It has not yet been determined if this will be reimplemented - https://github.com/hyprwm/hyprpaper/issues/292
++            try:
++                wpresult = subprocess.run(
++                        wallpaper_command,
++                        encoding="utf-8",
++                        capture_output=True,
++                        text=True,
++                        check=True
++                )
++                if wpresult.returncode == 0 or wpresult.stdout.strip() == "ok":
++                    result = "ok"
+                 time.sleep(0.1)
+             except Exception:
+                 retry_counter += 1
diff --git a/pkgs/by-name/wa/waypaper/package.nix b/pkgs/by-name/wa/waypaper/package.nix
index 34c1652f34a8..d42f3c4b9539 100644
--- a/pkgs/by-name/wa/waypaper/package.nix
+++ b/pkgs/by-name/wa/waypaper/package.nix
@@ -20,6 +20,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-wtYF9H56IARkrFbChtuhWtOietA88khQJSOpfDtGQro=";
   };
 
+  patches = [
+    ./hypr-compat.patch
+  ];
+
   nativeBuildInputs = [
     gobject-introspection
     wrapGAppsHook3
