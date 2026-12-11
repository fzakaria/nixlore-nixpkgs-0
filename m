From: "h" <h@h.wer.ee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-linguist: fix reproducibility
Date: Fri, 11 Dec 2026 01:17:58 +0000
Message-ID: <600577.patch.0f0988fba34a@nixpkgs.nixlore.dev>
In-Reply-To: <600577@nixpkgs.nixlore.dev>
References: <600577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600577/commits/0f0988fba34a66bafd58e193c9122b6caf397aa4
X-GitHub-Login: hello-smile6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-sort-samples_data.patch              | 25 +++++++++++++++++++
 pkgs/by-name/gi/github-linguist/package.nix   |  4 +++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/gi/github-linguist/0001-sort-samples_data.patch

diff --git a/pkgs/by-name/gi/github-linguist/0001-sort-samples_data.patch b/pkgs/by-name/gi/github-linguist/0001-sort-samples_data.patch
new file mode 100644
index 000000000000..18a9b272ed41
--- /dev/null
+++ b/pkgs/by-name/gi/github-linguist/0001-sort-samples_data.patch
@@ -0,0 +1,25 @@
+From f9d04d9ddb7d5deb3ca3aa2881d80117a18fc1cd Mon Sep 17 00:00:00 2001
+From: root <root@localhost>
+Date: Thu, 10 Dec 2026 17:06:26 -0800
+Subject: [PATCH] sort samples_data
+
+---
+ Rakefile | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/Rakefile b/Rakefile
+index e9a417e3..dd2e1397 100644
+--- a/Rakefile
++++ b/Rakefile
+@@ -44,7 +44,7 @@ end
+ task :samples => :compile do
+   require 'linguist/samples'
+   require 'pp'
+-  File.write 'lib/linguist/samples_data.rb', "#frozen_string_literal: true\nDATA = #{PP.pp(Linguist::Samples.data, +'')}"
++  File.write 'lib/linguist/samples_data.rb', "#frozen_string_literal: true\nDATA = #{PP.pp(Marshal.load(Marshal.dump(Linguist::Samples.data)), +'')}"
+ end
+ 
+ task :flex do
+-- 
+2.56.1
+
diff --git a/pkgs/by-name/gi/github-linguist/package.nix b/pkgs/by-name/gi/github-linguist/package.nix
index 07ada5f2eaba..f4c653654343 100644
--- a/pkgs/by-name/gi/github-linguist/package.nix
+++ b/pkgs/by-name/gi/github-linguist/package.nix
@@ -36,6 +36,10 @@ buildRubyGem rec {
     ruby
     ;
 
+  patches = [
+    ./0001-sort-samples_data.patch
+  ];
+
   doInstallCheck = true;
   dontBuild = false;
 
