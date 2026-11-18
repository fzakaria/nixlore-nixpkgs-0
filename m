From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] octoprint: 1.11.8 -> 2.0.1
Date: Wed, 18 Nov 2026 17:18:45 +0000
Message-ID: <590004.patch.934533ca1d08@nixpkgs.nixlore.dev>
In-Reply-To: <590004@nixpkgs.nixlore.dev>
References: <590004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590004/commits/934533ca1d088e3d6122958589b314426d13c843
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/by-name/oc/octoprint/ffmpeg-path.patch |  4 ++--
 pkgs/by-name/oc/octoprint/package.nix       | 16 +++++-----------
 2 files changed, 7 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/oc/octoprint/ffmpeg-path.patch b/pkgs/by-name/oc/octoprint/ffmpeg-path.patch
index 2e7c7dbe0642..c8c551a5822f 100644
--- a/pkgs/by-name/oc/octoprint/ffmpeg-path.patch
+++ b/pkgs/by-name/oc/octoprint/ffmpeg-path.patch
@@ -2,12 +2,12 @@ diff --git a/src/octoprint/server/api/settings.py b/src/octoprint/server/api/set
 index c3e6cea10..ced2f8fa0 100644
 --- a/src/octoprint/server/api/settings.py
 +++ b/src/octoprint/server/api/settings.py
-@@ -130,7 +130,7 @@ data["webcam"] = {
+@@ -322,7 +322,7 @@ data["webcam"] = {
              "webcamEnabled": s.getBoolean(["webcam", "webcamEnabled"]),
-             "snapshotTimeout": s.getInt(["webcam", "snapshotTimeout"]),
              "timelapseEnabled": s.getBoolean(["webcam", "timelapseEnabled"]),
 -            "ffmpegPath": s.get(["webcam", "ffmpeg"]),
 +            "ffmpegPath": "@ffmpeg@",
+             "ffmpegPathConfigured": bool(s.get(["webcam", "ffmpeg"])),
              "ffmpegCommandline": s.get(["webcam", "ffmpegCommandline"]),
              "bitrate": s.get(["webcam", "bitrate"]),
              "ffmpegThreads": s.get(["webcam", "ffmpegThreads"]),
diff --git a/pkgs/by-name/oc/octoprint/package.nix b/pkgs/by-name/oc/octoprint/package.nix
index 3e486480f51b..c29e9562a99b 100644
--- a/pkgs/by-name/oc/octoprint/package.nix
+++ b/pkgs/by-name/oc/octoprint/package.nix
@@ -4,9 +4,7 @@
   callPackage,
   lib,
   fetchFromGitHub,
-  # OctoPrint requires Python >=3.7, <3.14, so it cannot use the default python3
-  # while that points at 3.14.
-  python313,
+  python3,
   replaceVars,
   nix-update-script,
   nixosTests,
@@ -15,7 +13,7 @@
 }:
 let
 
-  py = python313.override {
+  py = python3.override {
     self = py;
     packageOverrides = lib.foldr lib.composeExtensions (self: super: { }) [
       # Built-in dependency
@@ -77,14 +75,14 @@ let
       (self: super: {
         octoprint = self.buildPythonPackage rec {
           pname = "OctoPrint";
-          version = "1.11.8";
+          version = "2.0.1";
           format = "setuptools";
 
           src = fetchFromGitHub {
             owner = "OctoPrint";
             repo = "OctoPrint";
             rev = version;
-            hash = "sha256-yTHzBqwVxAP6EokiWqD/SR6P2X4gIGyiyzNH0UzzDB4=";
+            hash = "sha256-VNKc+bsWd5Pjt7s6k1kiWuYPnoxRxKeFIH74mztF+n8=";
           };
 
           propagatedBuildInputs =
@@ -105,14 +103,11 @@ let
               flask-login
               flask-limiter
               frozendict
-              itsdangerous
-              jinja2
               libpass
               limits
               markdown
               markupsafe
               netaddr
-              netifaces
               octoprint-filecheck
               octoprint-firmwarecheck
               packaging
@@ -126,7 +121,6 @@ let
               pyyaml
               regex
               requests
-              rsa
               sarge
               semantic-version
               sentry-sdk
@@ -140,8 +134,8 @@ let
               wrapt
               zeroconf
               zipstream-ng
-              class-doc
               pydantic
+              html-sanitizer
             ]
             ++ lib.optionals stdenv.hostPlatform.isDarwin [ py.pkgs.appdirs ]
             ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ octoprint-pisupport ];
