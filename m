From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limine-full: migrate override to by-name wrapper to reduce merge conflicts
Date: Thu, 19 Nov 2026 00:32:09 +0000
Message-ID: <590176.patch.d5cd77127198@nixpkgs.nixlore.dev>
In-Reply-To: <590176@nixpkgs.nixlore.dev>
References: <590176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590176/commits/d5cd7712719874c580e8abe49382e8648af4c0cb
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/limine-full/package.nix | 7 +++++++
 pkgs/top-level/all-packages.nix         | 2 --
 2 files changed, 7 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/li/limine-full/package.nix

diff --git a/pkgs/by-name/li/limine-full/package.nix b/pkgs/by-name/li/limine-full/package.nix
new file mode 100644
index 000000000000..84c040db4013
--- /dev/null
+++ b/pkgs/by-name/li/limine-full/package.nix
@@ -0,0 +1,7 @@
+{
+  limine,
+}:
+
+limine.override {
+  enableAll = true;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3caa339be39c..5203830b90e7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2124,8 +2124,6 @@ with pkgs;
 
   lean = lean4;
 
-  limine-full = limine.override { enableAll = true; };
-
   logstash7 = callPackage ../tools/misc/logstash/7.x.nix {
     # https://www.elastic.co/support/matrix#logstash-and-jvm
     jre = jdk11_headless;
