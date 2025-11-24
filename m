From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] asmrepl: update bundler dependencies
Date: Mon, 24 Nov 2025 14:17:12 +0000
Message-ID: <464594.patch.6be281212cde@nixpkgs.nixlore.dev>
In-Reply-To: <464594@nixpkgs.nixlore.dev>
References: <464594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464594/commits/6be281212cdeafddce4e3b80a874b29d128df9d8
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update Gemfile.lock with racc and rbs dependencies
- Modernize meta attribute usage (remove 'with lib')
---
 pkgs/by-name/as/asmrepl/Gemfile      |  6 ++++--
 pkgs/by-name/as/asmrepl/Gemfile.lock | 13 ++++++++-----
 2 files changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/as/asmrepl/Gemfile b/pkgs/by-name/as/asmrepl/Gemfile
index 0b617ffb90b2..84934b784f2f 100644
--- a/pkgs/by-name/as/asmrepl/Gemfile
+++ b/pkgs/by-name/as/asmrepl/Gemfile
@@ -1,3 +1,5 @@
-source 'https://rubygems.org' do
+source 'https://rubygems.org'
   gem 'asmrepl'
-end
+  # Extra dependencies
+  gem 'racc', '~> 1.8'
+  gem 'rbs', '~> 3.9'
diff --git a/pkgs/by-name/as/asmrepl/Gemfile.lock b/pkgs/by-name/as/asmrepl/Gemfile.lock
index f845e91b6c90..f549336a9a59 100644
--- a/pkgs/by-name/as/asmrepl/Gemfile.lock
+++ b/pkgs/by-name/as/asmrepl/Gemfile.lock
@@ -1,18 +1,21 @@
-GEM
-  specs:
-
 GEM
   remote: https://rubygems.org/
   specs:
     asmrepl (1.0.3)
       fisk (~> 2)
     fisk (2.3.0)
+    logger (1.7.0)
+    racc (1.8.1)
+    rbs (3.9.5)
+      logger
 
 PLATFORMS
   ruby
 
 DEPENDENCIES
-  asmrepl!
+  asmrepl
+  racc (~> 1.8)
+  rbs (~> 3.9)
 
 BUNDLED WITH
-   2.2.24
+   2.7.2
