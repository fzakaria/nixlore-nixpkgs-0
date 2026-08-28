From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.xrootd: fix VERSION
Date: Fri, 28 Aug 2026 19:47:45 +0000
Message-ID: <557487.patch.61fb61cd303c@nixpkgs.nixlore.dev>
In-Reply-To: <557487@nixpkgs.nixlore.dev>
References: <557487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557487/commits/61fb61cd303c4c8a3c6ac8e01fb564ec3bbe2f7c
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: GLM 5.3 Flash <noreply@z.ai>
---
 pkgs/development/python-modules/xrootd/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/xrootd/default.nix b/pkgs/development/python-modules/xrootd/default.nix
index 685b35a092c9..b05703719bd5 100644
--- a/pkgs/development/python-modules/xrootd/default.nix
+++ b/pkgs/development/python-modules/xrootd/default.nix
@@ -14,6 +14,16 @@ buildPythonPackage rec {
 
   sourceRoot = "${src.name}/python";
 
+  # The VERSION file exported from the upstream git repository contains an
+  # unexpanded `$Format:%(describe)$` placeholder, and there is no git
+  # repository available to `git describe`, so upstream's `get_version()`
+  # would fall back to a `5.9-rc<date>` development version and fail the
+  # pythonMetadataCheckPhase. Write the actual version instead.
+  postPatch = ''
+    rm VERSION
+    echo -n "${xrootd.version}" > VERSION
+  '';
+
   env.CMAKE_ARGS = lib.toString [
     (lib.cmakeFeature "XRootD_INCLUDE_DIR" "${lib.getDev xrootd}/include/xrootd;${src}/src")
   ];
