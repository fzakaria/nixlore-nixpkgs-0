From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.locust: patch for cve-2026-111883
Date: Mon, 09 Nov 2026 03:20:57 +0000
Message-ID: <585247.patch.55de54575e04@nixpkgs.nixlore.dev>
In-Reply-To: <585247@nixpkgs.nixlore.dev>
References: <585247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585247/commits/55de54575e04803b7d69977fe004d9f12104c6d6
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumping to version 2.4.7 of `locust` is not possible as
`python3Packages.geventhttpclient` is less than version 2.5 on
`nixos-26.05`; it is currently at version 2.3.7.

Relaxing the dependency is not appropriate as the package explicitly
depends on changes incorporated into that version.

Not-cherry-picked-because: patch not present on master
---
 .../python-modules/locust/default.nix         | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/pkgs/development/python-modules/locust/default.nix b/pkgs/development/python-modules/locust/default.nix
index 5fc4fb0e3b7b..664ed71439cf 100644
--- a/pkgs/development/python-modules/locust/default.nix
+++ b/pkgs/development/python-modules/locust/default.nix
@@ -4,6 +4,7 @@
   python,
   callPackage,
   fetchFromGitHub,
+  fetchpatch2,
   hatchling,
   hatch-vcs,
   pytestCheckHook,
@@ -38,6 +39,33 @@ buildPythonPackage rec {
     hash = "sha256-+0B4S524UjvaYl7VTZ1IY7UuBuDjUBqOvjHu0UVOi6A=";
   };
 
+  patches =
+    let
+      # Patch to fix CVE-2026-111883.
+      url = "https://github.com/locustio/locust/commit/3a1d0caa5bde59494ede55f513fcb4becbf406a0.patch?full_index=1";
+    in
+    [
+      # Remove when version >= 2.47.0.
+      (fetchpatch2 {
+        inherit url;
+        hash = "sha256-qd0nwy59DlfIMwxQga0EZ+msNJW4BQxV1N0xcrYCDxY=";
+        excludes = [ "locust/test/test_web.py" ];
+      })
+      # Remove when version >= 2.47.0.
+      (fetchpatch2 {
+        inherit url;
+        hash = "sha256-kZWC2Hk6mIrBS9wV43Iy6OeI3Ge6cvTjTe4nzcusXww=";
+        includes = [ "locust/test/test_web.py" ];
+        # There are 17 hunks in total, hunks 15-17 are not present
+        # in version 2.43.1, with the functions having been introduced as part
+        # of release 2.47.0.
+        # The functions are:
+        # def test_swarm_replaces_run_time_timer(self)
+        # def test_swarm_run_time_expires_and_stops_test(self):
+        hunks = [ "1-14" ];
+      })
+    ];
+
   postPatch = ''
     substituteInPlace locust/test/test_main.py \
       --replace-fail '"locust"' '"${placeholder "out"}/bin/locust"'
