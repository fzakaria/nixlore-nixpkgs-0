From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] hushboard: fix runtime error
Date: Sat, 27 Sep 2025 10:02:31 +0000
Message-ID: <446600.patch.2e0944ad8bcd@nixpkgs.nixlore.dev>
In-Reply-To: <446600@nixpkgs.nixlore.dev>
References: <446600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446600/commits/2e0944ad8bcdefd1e05d82b4bd2f9de53411b024
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hushboard/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/hu/hushboard/package.nix b/pkgs/by-name/hu/hushboard/package.nix
index 9100ced60c3b..16fadc50b2eb 100644
--- a/pkgs/by-name/hu/hushboard/package.nix
+++ b/pkgs/by-name/hu/hushboard/package.nix
@@ -9,6 +9,7 @@
   librsvg,
   wrapGAppsHook3,
   nix-update-script,
+  fetchpatch,
 }:
 
 python3Packages.buildPythonApplication {
@@ -23,6 +24,14 @@ python3Packages.buildPythonApplication {
     hash = "sha256-z5ZSqcdKUHWt7kgW7ISZJei2YzVZHJGOqJ2IXv3qiWQ=";
   };
 
+  patches = [
+    # https://github.com/stuartlangridge/hushboard/pull/30
+    (fetchpatch {
+      url = "https://github.com/stuartlangridge/hushboard/commit/b17b58cd00eb9af8184f8dcb010bbae7f9bc470c.patch";
+      hash = "sha256-C03hq2ttXY8DJzrarQvFIzo29d+owZVIHZRA28fq7Z8=";
+    })
+  ];
+
   build-system = with python3Packages; [ setuptools ];
 
   nativeBuildInputs = [
