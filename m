From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] androidenv: fingerprint latest versions
Date: Thu, 16 Oct 2025 08:19:51 +0000
Message-ID: <452515.patch.3df3b74864c2@nixpkgs.nixlore.dev>
In-Reply-To: <452515@nixpkgs.nixlore.dev>
References: <452515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452515/commits/3df3b74864c2393d1bce319898cf200068e7c84b
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update script needs the old version present in the version file, so
give it something to use.
---
 pkgs/development/mobile/androidenv/test-suite.nix |  2 +-
 pkgs/development/mobile/androidenv/update.rb      | 11 ++++++++---
 2 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/mobile/androidenv/test-suite.nix b/pkgs/development/mobile/androidenv/test-suite.nix
index ad77963605f3..fe4f3b11451a 100644
--- a/pkgs/development/mobile/androidenv/test-suite.nix
+++ b/pkgs/development/mobile/androidenv/test-suite.nix
@@ -18,7 +18,7 @@ let
 in
 stdenv.mkDerivation {
   name = "androidenv-test-suite";
-  version = lib.substring 0 8 (builtins.hashFile "sha256" ./repo.json);
+  version = (lib.importJSON ./repo.json).latest.fingerprint or "0000000000000000";
   buildInputs = lib.attrValues all-tests;
 
   buildCommand = ''
diff --git a/pkgs/development/mobile/androidenv/update.rb b/pkgs/development/mobile/androidenv/update.rb
index 0b5f3be92fbc..e2d33b2e47ae 100755
--- a/pkgs/development/mobile/androidenv/update.rb
+++ b/pkgs/development/mobile/androidenv/update.rb
@@ -2,6 +2,7 @@
 #!nix-shell -i ruby -p "ruby.withPackages (ps: with ps; [ slop curb nokogiri ])"
 
 require 'json'
+require 'digest'
 require 'rubygems'
 require 'shellwords'
 require 'erb'
@@ -560,11 +561,15 @@ fixup_result = fixup(result)
 # Regular installation of Android SDK would keep the previously installed packages even if they are not
 # in the uptodate XML files, so here we try to support this logic by keeping un-available packages,
 # therefore the old packages will work as long as the links are working on the Google servers.
-output = merge input, fixup_result
+output = sort_recursively(merge(input, fixup_result))
+
+# Fingerprint the latest versions.
+fingerprint = Digest::SHA256.hexdigest(output['latest'].tap {_1.delete 'fingerprint'}.to_json)[0...16]
+output['latest']['fingerprint'] = fingerprint
 
 # Write the repository. Append a \n to keep nixpkgs Github Actions happy.
 STDERR.puts "Writing #{opts[:output]}"
-File.write opts[:output], (JSON.pretty_generate(sort_recursively(output)) + "\n")
+File.write opts[:output], (JSON.pretty_generate(output) + "\n")
 
 # Output metadata for the nixpkgs update script.
 if ENV['UPDATE_NIX_ATTR_PATH']
@@ -578,7 +583,7 @@ if ENV['UPDATE_NIX_ATTR_PATH']
 
   cur_latest.each do |k, v|
     prev = prev_latest[k]
-    if prev && prev != v
+    if k != 'fingerprint' && prev && prev != v
       old_versions << "#{k}:#{prev}"
       new_versions << "#{k}:#{v}"
       changes << "#{k}: #{prev} -> #{v}"
