From: "mtnash" <git@mtna.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] discourse: fix restrictive imagemagick policy breaking on required symlinks in paths
Date: Sat, 26 Sep 2026 18:21:13 +0000
Message-ID: <567217.patch.b3d484553b1a@nixpkgs.nixlore.dev>
In-Reply-To: <567217@nixpkgs.nixlore.dev>
References: <567217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567217/commits/b3d484553b1a027b589ab03b8c683e89b2e3e3ca
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0ad08425d206e052f95a3fa756538904738b1c0a)
---
 pkgs/servers/web-apps/discourse/default.nix           |  3 +++
 .../web-apps/discourse/optimize-image-fix.patch       | 11 +++++++++++
 .../web-apps/discourse/safe-exec-from-nix-store.patch |  8 +++++---
 3 files changed, 19 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/servers/web-apps/discourse/optimize-image-fix.patch

diff --git a/pkgs/servers/web-apps/discourse/default.nix b/pkgs/servers/web-apps/discourse/default.nix
index 07ef34e6344e..99bd0ed170e0 100644
--- a/pkgs/servers/web-apps/discourse/default.nix
+++ b/pkgs/servers/web-apps/discourse/default.nix
@@ -517,6 +517,9 @@ let
       # Our app/assets/generated folder is a symlink, but the ruby File.mkdir_p doesn't allow
       # a symlink in the way to the last directory. This patch explicitly resolves the symlink.
       ./resolve_generated_assets_symlink.patch
+
+      # in the imagemagick sandbox, symlinks permissions are checked (as you would hope) but this causes other problems..
+      ./optimize-image-fix.patch
     ];
 
     postPatch = ''
diff --git a/pkgs/servers/web-apps/discourse/optimize-image-fix.patch b/pkgs/servers/web-apps/discourse/optimize-image-fix.patch
new file mode 100644
index 000000000000..56632d374b42
--- /dev/null
+++ b/pkgs/servers/web-apps/discourse/optimize-image-fix.patch
@@ -0,0 +1,11 @@
+diff --git a/config/imagemagick/policy.xml b/config/imagemagick/policy.xml
+index a29d02c021b..8075d701fee 100644
+--- a/config/imagemagick/policy.xml
++++ b/config/imagemagick/policy.xml
+@@ -41,5 +41,5 @@
+   <!-- HISTOGRAM/INFO: Upload#calculate_dominant_color! -->
+   <policy domain="coder" rights="read|write" pattern="{HISTOGRAM,INFO}"/>
+ 
+-  <policy domain="system" name="symlink" rights="none" pattern="follow"/>
++  <policy domain="system" name="symlink" rights="read|write" pattern="follow"/>
+ </policymap>
diff --git a/pkgs/servers/web-apps/discourse/safe-exec-from-nix-store.patch b/pkgs/servers/web-apps/discourse/safe-exec-from-nix-store.patch
index 7e3799eccb33..e652eff3924a 100644
--- a/pkgs/servers/web-apps/discourse/safe-exec-from-nix-store.patch
+++ b/pkgs/servers/web-apps/discourse/safe-exec-from-nix-store.patch
@@ -1,12 +1,14 @@
 diff --git a/lib/discourse/safe_exec.rb b/lib/discourse/safe_exec.rb
-index dc32954245c..259bfd99f0c 100644
+index dc32954245c..a89d9afac97 100644
 --- a/lib/discourse/safe_exec.rb
 +++ b/lib/discourse/safe_exec.rb
-@@ -5,7 +5,7 @@ require "landlock"
+@@ -4,8 +4,8 @@ require "landlock"
+ 
  module Discourse
    class SafeExec
-     DEFAULT_READ_PATHS = %w[/bin /lib /lib64 /usr].freeze
+-    DEFAULT_READ_PATHS = %w[/bin /lib /lib64 /usr].freeze
 -    DEFAULT_EXECUTE_PATHS = %w[/bin /lib /lib64 /usr].freeze
++    DEFAULT_READ_PATHS = %w[/bin /lib /lib64 /usr /nix/store].freeze
 +    DEFAULT_EXECUTE_PATHS = %w[/bin /lib /lib64 /usr /nix/store].freeze
  
      def self.capture(
