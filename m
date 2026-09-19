From: "Sayuri Nekomiya" <contactme@awsl.rip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] evil-winrm: fix startup with Ruby 3.4
Date: Sat, 19 Sep 2026 06:35:35 +0000
Message-ID: <564799.patch.502be539f374@nixpkgs.nixlore.dev>
In-Reply-To: <564799@nixpkgs.nixlore.dev>
References: <564799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564799/commits/502be539f3747201920c059be1bdd8c38eb28c05
X-GitHub-Login: YuriNek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ruby 3.4 no longer includes csv as a default gem, but winrm-fs requires it. Add csv to the bundle and add a version test to catch startup regressions.

Assisted-by: OpenCode (OpenAI gpt-6-astra)
---
 pkgs/by-name/ev/evil-winrm/Gemfile      |  1 +
 pkgs/by-name/ev/evil-winrm/Gemfile.lock |  2 ++
 pkgs/by-name/ev/evil-winrm/gemset.nix   | 10 ++++++++++
 pkgs/by-name/ev/evil-winrm/package.nix  |  5 +++++
 4 files changed, 18 insertions(+)

diff --git a/pkgs/by-name/ev/evil-winrm/Gemfile b/pkgs/by-name/ev/evil-winrm/Gemfile
index ebdf6f575a05..908e9cf75fbc 100644
--- a/pkgs/by-name/ev/evil-winrm/Gemfile
+++ b/pkgs/by-name/ev/evil-winrm/Gemfile
@@ -5,3 +5,4 @@ gem 'winrm-fs'
 gem 'stringio'
 gem 'logger'
 gem 'fileutils'
+gem 'csv'
diff --git a/pkgs/by-name/ev/evil-winrm/Gemfile.lock b/pkgs/by-name/ev/evil-winrm/Gemfile.lock
index 0c88daea6d14..d466acfa6faa 100644
--- a/pkgs/by-name/ev/evil-winrm/Gemfile.lock
+++ b/pkgs/by-name/ev/evil-winrm/Gemfile.lock
@@ -4,6 +4,7 @@ GEM
     base64 (0.3.0)
     bigdecimal (3.3.1)
     builder (3.3.0)
+    csv (3.3.2)
     erubi (1.13.1)
     ffi (1.17.2)
     fileutils (1.7.3)
@@ -48,6 +49,7 @@ PLATFORMS
   ruby
 
 DEPENDENCIES
+  csv
   fileutils
   logger
   stringio
diff --git a/pkgs/by-name/ev/evil-winrm/gemset.nix b/pkgs/by-name/ev/evil-winrm/gemset.nix
index 54c38cb871a5..ed4910fd629a 100644
--- a/pkgs/by-name/ev/evil-winrm/gemset.nix
+++ b/pkgs/by-name/ev/evil-winrm/gemset.nix
@@ -29,6 +29,16 @@
     };
     version = "3.3.0";
   };
+  csv = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0kmx36jjh2sahd989vcvw74lrlv07dqc3rnxchc5sj2ywqsw3w3g";
+      type = "gem";
+    };
+    version = "3.3.2";
+  };
   erubi = {
     groups = [ "default" ];
     platforms = [ ];
diff --git a/pkgs/by-name/ev/evil-winrm/package.nix b/pkgs/by-name/ev/evil-winrm/package.nix
index d1e8cb0de4dd..b9c841d3f8ac 100644
--- a/pkgs/by-name/ev/evil-winrm/package.nix
+++ b/pkgs/by-name/ev/evil-winrm/package.nix
@@ -7,6 +7,7 @@
   bundlerUpdateScript,
   writeText,
   krb5,
+  testers,
   sslLegacyProvider ? false,
 }:
 let
@@ -64,6 +65,10 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru.updateScript = bundlerUpdateScript "evil-winrm";
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+    version = "v${finalAttrs.version}";
+  };
 
   meta = {
     description = "WinRM shell for hacking/pentesting";
