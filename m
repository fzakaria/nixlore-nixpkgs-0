From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] zotero: 10.0.6 -> 10.0.8
Date: Sat, 14 Nov 2026 01:42:42 +0000
Message-ID: <587931.patch.251ea192648e@nixpkgs.nixlore.dev>
In-Reply-To: <587931@nixpkgs.nixlore.dev>
References: <587931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587931/commits/251ea192648e9486f70c28c79d5879441c9e0b89
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream added a step that downloads the onecrl certificate revocation
lists. We have to manually download the list, and because upstream might
very well mutate it, we use archive.org for it.
---
 pkgs/by-name/zo/zotero/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
index 7ee24d84df34..8fc5a9bf3e34 100644
--- a/pkgs/by-name/zo/zotero/package.nix
+++ b/pkgs/by-name/zo/zotero/package.nix
@@ -41,15 +41,22 @@ let
     hash = "sha256-FeMoYV5T8cNzdPRFZ/EIr/z4DP3AexANoVmlrtFdm1k=";
   };
 
+  oneCrl = fetchurl {
+    # https://firefox.settings.services.mozilla.com/v1/buckets/security-state/collections/onecrl/changeset?_expected=0 is probably mutable
+    url = "https://web.archive.org/web/20261107133341/https://firefox.settings.services.mozilla.com/v1/buckets/security-state/collections/onecrl/changeset?_expected=0";
+    name = "firefox-onecrl";
+    hash = "sha256-dcYd2cPIGHZKqDBYOQra8i866wh4Owl17k7WYoDKbM4=";
+  };
+
   pname = "zotero";
-  version = "10.0.6";
+  version = "10.0.8";
 
   src = fetchFromGitHub {
     owner = "zotero";
     repo = "zotero";
     tag = version;
     fetchSubmodules = true;
-    hash = "sha256-x3Y+rDhfhAA54MgTRQeME8eAjfmWKuz7XitdUrCjEoQ=";
+    hash = "sha256-wHcMOTb6cLY1NoDBtsYQPFAShN5qrJA51WgTEsmMlWA=";
   };
 
   pdf-js = buildNpmPackage {
@@ -226,6 +233,9 @@ buildNpmPackage (finalAttrs: {
 
     patchShebangs --build app/ test/
 
+    substituteInPlace app/scripts/fetch_onecrl \
+      --replace-fail 'curl -sSf --retry 3 "$URL" -o "$tmp_file"' 'cp "${oneCrl}" "$tmp_file"'
+
     # Skip some flaky/failing tests
     rm test/tests/retractionsTest.js test/tests/debugTest.js
     for test in \
