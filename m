From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsyslog: 8.2606.0 -> 8.2608.0, fix CVE-2026-78002
Date: Thu, 03 Sep 2026 13:31:28 +0000
Message-ID: <559531.patch.70255c570431@nixpkgs.nixlore.dev>
In-Reply-To: <559531@nixpkgs.nixlore.dev>
References: <559531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559531/commits/70255c5704316232c4a2234ae1939061d8d0536f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://redirect.github.com/rsyslog/rsyslog/releases/tag/v8.2608.0

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
(cherry picked from commit 01bb688abe384cbd916a1405e830fa8e1976b5b5)
---
 pkgs/by-name/rs/rsyslog/package.nix | 22 ++++++----------------
 1 file changed, 6 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/rs/rsyslog/package.nix b/pkgs/by-name/rs/rsyslog/package.nix
index 457dc5947992..b827dc882941 100644
--- a/pkgs/by-name/rs/rsyslog/package.nix
+++ b/pkgs/by-name/rs/rsyslog/package.nix
@@ -66,29 +66,19 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rsyslog";
-  version = "8.2606.0";
+  version = "8.2608.0";
 
   src = fetchurl {
     url = "https://www.rsyslog.com/files/download/rsyslog/rsyslog-${finalAttrs.version}.tar.gz";
-    hash = "sha256-JXSz8waOaVXrlO9WQ+K2pbhYXMjqp3IJ/1y8Hi5fceU=";
+    hash = "sha256-49YMg0BSaMQi+V/ux0BFWhzEuRHQC9hCTV0ScrxQmxo=";
   };
 
   patches = [
-    # Remove with rsyslog 8.2608.0 or newer.
+    # Remove with the first rsyslog release containing this fix.
     (fetchpatch {
-      name = "CVE-2026-19654.patch";
-      url = "https://github.com/rsyslog/rsyslog/commit/f7f774228273730ba1075f4cd457ae78303a8f08.patch";
-      hash = "sha256-ww8Ade2eKrQygJduLMPFjxd/fmBnpQ4ePLEzHffPy90=";
-    })
-
-    # Fix imjournal invalidation reopen busy-loop.
-    # Remove with rsyslog 8.2608.0 or newer.
-    # https://github.com/rsyslog/rsyslog/pull/7384
-    (fetchpatch {
-      name = "imjournal-invalidation-reopen-busy-loop.patch";
-      url = "https://github.com/rsyslog/rsyslog/commit/383f80f21f16c3c94e7d7a57b0a5af12cdac9d75.patch";
-      excludes = [ "ChangeLog" ];
-      hash = "sha256-RlhXoK+dAPBN2wu4V7GoFw/d+uWQzO7+nUkW5+z7QJY=";
+      name = "CVE-2026-78002.patch";
+      url = "https://github.com/rsyslog/rsyslog/commit/667e3f61aec5ee02c5c2ee6f0f8accf6fe4301a9.patch";
+      hash = "sha256-QsxOJCvr6VBbLbXzednwgvCfisSvNm6zfxPaMFxXVT0=";
     })
   ];
 
