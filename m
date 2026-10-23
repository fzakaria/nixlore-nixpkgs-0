From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blink-qt: use cacert bundle instead of vendored CA bundle
Date: Fri, 23 Oct 2026 11:40:02 +0000
Message-ID: <577808.patch.99b54fc4ce94@nixpkgs.nixlore.dev>
In-Reply-To: <577808@nixpkgs.nixlore.dev>
References: <577808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577808/commits/99b54fc4ce941ded0d42d73495de1f7a46a5a31f
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/bl/blink-qt/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/bl/blink-qt/package.nix b/pkgs/by-name/bl/blink-qt/package.nix
index fdf7bfce63df..82b86930ce06 100644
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
