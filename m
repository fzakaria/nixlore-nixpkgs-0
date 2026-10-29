From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] blink-qt: use cacert bundle instead of vendored CA bundle
Date: Thu, 29 Oct 2026 01:01:25 +0000
Message-ID: <580329.patch.ab2fd332cf8e@nixpkgs.nixlore.dev>
In-Reply-To: <580329@nixpkgs.nixlore.dev>
References: <580329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580329/commits/ab2fd332cf8e41e83072b9fceddf686f7939f87c
X-GitHub-Login: OscarLezcano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 99b54fc4ce941ded0d42d73495de1f7a46a5a31f)
---
 pkgs/by-name/bl/blink-qt/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/bl/blink-qt/package.nix b/pkgs/by-name/bl/blink-qt/package.nix
index 395bffbe4d39..26f5841af85d 100644
--- a/pkgs/by-name/bl/blink-qt/package.nix
+++ b/pkgs/by-name/bl/blink-qt/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  cacert,
   fetchFromGitHub,
   fetchpatch2,
   python3Packages,
@@ -70,6 +71,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
     makeWrapperArgs+=("''${qtWrapperArgs[@]}")
   '';
 
+  postFixup = ''
+    rm $out/share/blink/tls/ca.crt
+    ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/share/blink/tls/ca.crt
+  '';
+
   pythonImportsCheck = [ "blink" ];
 
   # no upstream tests exist
