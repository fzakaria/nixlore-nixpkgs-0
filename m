From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mastodon: skip gems in groups development and test
Date: Tue, 17 Nov 2026 21:59:18 +0000
Message-ID: <589651.patch.7b54408b65b3@nixpkgs.nixlore.dev>
In-Reply-To: <589651@nixpkgs.nixlore.dev>
References: <589651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589651/commits/7b54408b65b35d2e14a6f28dff058ab43fe9efdf
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Limit Mastodon to the gem groups it needs.
This avoids the unfree gem `brakeman`.

Assisted-by: Claude:claude-fable-5-2
---
 pkgs/by-name/ma/mastodon/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/ma/mastodon/package.nix b/pkgs/by-name/ma/mastodon/package.nix
index ba815c9991bd..26b1d730a0e9 100644
--- a/pkgs/by-name/ma/mastodon/package.nix
+++ b/pkgs/by-name/ma/mastodon/package.nix
@@ -8,6 +8,7 @@
   callPackage,
   ruby_3_4,
   writeShellScript,
+  runCommand,
   brotli,
   python3,
 
@@ -39,6 +40,20 @@ stdenv.mkDerivation rec {
     name = "${pname}-gems-${version}";
     inherit version gemset ruby;
     gemdir = src;
+    # skip groups `development` and `test`
+    groups = [
+      "default"
+      "production"
+      "opentelemetry"
+      "pam_authentication"
+    ];
+    # mark unneeded groups optional so we can skip them
+    gemfile = runCommand "Gemfile" { } ''
+      substitute ${src}/Gemfile $out \
+        --replace-fail "group :test do" "group :test, optional: true do" \
+        --replace-fail "group :development do" "group :development, optional: true do" \
+        --replace-fail "group :development, :test do" "group :development, :test, optional: true do"
+    '';
   };
 
   mastodonModules = stdenv.mkDerivation (finalAttrs: {
