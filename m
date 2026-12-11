From: "h" <h@h.wer.ee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-linguist: fix reproducibility
Date: Fri, 11 Dec 2026 01:17:58 +0000
Message-ID: <600577.patch.1057a9ea1924@nixpkgs.nixlore.dev>
In-Reply-To: <600577@nixpkgs.nixlore.dev>
References: <600577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600577/commits/1057a9ea192464c414f807b5722ab2a8e4bcdd5e
X-GitHub-Login: hello-smile6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211011758.RJl9lLBjGU95vw1MWvgNYu5ELblsW_o8vKDwJ6oUyfc@z>

---
 pkgs/by-name/gi/github-linguist/package.nix         |  4 ++++
 .../gi/github-linguist/sort-samples_data.patch      | 13 +++++++++++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/by-name/gi/github-linguist/sort-samples_data.patch

diff --git a/pkgs/by-name/gi/github-linguist/package.nix b/pkgs/by-name/gi/github-linguist/package.nix
index 07ada5f2eaba..0e490cb8d807 100644
--- a/pkgs/by-name/gi/github-linguist/package.nix
+++ b/pkgs/by-name/gi/github-linguist/package.nix
@@ -36,6 +36,10 @@ buildRubyGem rec {
     ruby
     ;
 
+  patches = [
+    ./sort-samples_data.patch
+  ];
+
   doInstallCheck = true;
   dontBuild = false;
 
diff --git a/pkgs/by-name/gi/github-linguist/sort-samples_data.patch b/pkgs/by-name/gi/github-linguist/sort-samples_data.patch
new file mode 100644
index 000000000000..62f3bd5abf97
--- /dev/null
+++ b/pkgs/by-name/gi/github-linguist/sort-samples_data.patch
@@ -0,0 +1,13 @@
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
