From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] calls: add GNOME update script
Date: Thu, 06 Aug 2026 13:31:12 +0000
Message-ID: <549878.patch.d79f1c651949@nixpkgs.nixlore.dev>
In-Reply-To: <549878@nixpkgs.nixlore.dev>
References: <549878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549878/commits/d79f1c6519496879af758b623e2bc49289cbfdf6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5ffe1494ce34f111f55ede325362a4ff20a00c95)
---
 pkgs/by-name/ca/calls/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ca/calls/package.nix b/pkgs/by-name/ca/calls/package.nix
index 911701b3a77a..e5bbe584a4c1 100644
--- a/pkgs/by-name/ca/calls/package.nix
+++ b/pkgs/by-name/ca/calls/package.nix
@@ -11,6 +11,7 @@
   mobile-broadband-provider-info,
   modemmanager,
   gmobile,
+  gnome,
   gtk4,
   gom,
   gsound,
@@ -123,6 +124,12 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postCheck
   '';
 
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "calls";
+    };
+  };
+
   meta = {
     description = "Phone dialer and call handler";
     longDescription = "GNOME Calls is a phone dialer and call handler. Setting NixOS option `programs.calls.enable = true` is recommended.";
