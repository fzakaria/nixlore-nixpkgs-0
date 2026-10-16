From: "Cryolitia PukNgae" <cryolitia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-linguist: 9.5.0 -> 9.7.0
Date: Fri, 16 Oct 2026 10:14:10 +0000
Message-ID: <574786.patch.5f71e6c54d3c@nixpkgs.nixlore.dev>
In-Reply-To: <574786@nixpkgs.nixlore.dev>
References: <574786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574786/commits/5f71e6c54d3cf2227d15d9b1f22e9953b579b14c
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/github-linguist/Gemfile.lock | 3 +--
 pkgs/by-name/gi/github-linguist/gemset.nix   | 2 +-
 pkgs/by-name/gi/github-linguist/package.nix  | 6 +++---
 3 files changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gi/github-linguist/Gemfile.lock b/pkgs/by-name/gi/github-linguist/Gemfile.lock
index 98ae39886916..109fbda25808 100644
--- a/pkgs/by-name/gi/github-linguist/Gemfile.lock
+++ b/pkgs/by-name/gi/github-linguist/Gemfile.lock
@@ -1,7 +1,7 @@
 PATH
   remote: .
   specs:
-    github-linguist (9.5.0)
+    github-linguist (9.7.0)
       cgi
       charlock_holmes (~> 0.7.7)
       mini_mime (~> 1.0)
@@ -91,7 +91,6 @@ PLATFORMS
   ruby
 
 DEPENDENCIES
-  bundler (~> 2.0)
   byebug
   github-linguist!
   licensed (~> 5.0)
diff --git a/pkgs/by-name/gi/github-linguist/gemset.nix b/pkgs/by-name/gi/github-linguist/gemset.nix
index 653c96e3f201..89015c85d268 100644
--- a/pkgs/by-name/gi/github-linguist/gemset.nix
+++ b/pkgs/by-name/gi/github-linguist/gemset.nix
@@ -128,7 +128,7 @@
       path = ./.;
       type = "path";
     };
-    version = "9.5.0";
+    version = "9.7.0";
   };
   io-console = {
     groups = [
diff --git a/pkgs/by-name/gi/github-linguist/package.nix b/pkgs/by-name/gi/github-linguist/package.nix
index 448bc0cef2f9..07ada5f2eaba 100644
--- a/pkgs/by-name/gi/github-linguist/package.nix
+++ b/pkgs/by-name/gi/github-linguist/package.nix
@@ -8,12 +8,12 @@
 
 let
   gemName = "github-linguist";
-  version = "9.5.0";
+  version = "9.7.0";
   src = fetchFromGitHub {
     owner = "github-linguist";
     repo = "linguist";
     tag = "v${version}";
-    hash = "sha256-kxPiHsWrd+iwvasXfHiwZYAJFMmzZGOsZtsor5Jf1fg=";
+    hash = "sha256-dRpZBATBpLBVjwiTiWuCnd0WGMwQqaHT/XUl1mS3LD8=";
   };
 
   deps = bundlerEnv {
@@ -42,7 +42,7 @@ buildRubyGem rec {
   postInstall = ''
     export GEM_PATH="${deps}/lib/ruby/gems/${ruby.version.libDir}"
     bundle exec rake samples
-    install --mode=0644 -Dm 0755 lib/linguist/samples.json $out/lib/ruby/gems/${ruby.version.libDir}/gems/${name}/lib/linguist
+    install --mode=0644 -Dm 0755 lib/linguist/samples_data.rb $out/lib/ruby/gems/${ruby.version.libDir}/gems/${name}/lib/linguist
 
     wrapProgram "$out/bin/github-linguist" \
       --set GEM_PATH "${deps}/lib/ruby/gems/${ruby.version.libDir}"
