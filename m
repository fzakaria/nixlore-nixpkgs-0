From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] gprof2dot: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:36 +0000
Message-ID: <575218.patch.27986ba2a6a6@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/27986ba2a6a6943f78305ff52b44f0a6622a52b5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gprof2dot/package.nix | 1 +
 pkgs/top-level/all-packages.nix       | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/gp/gprof2dot/package.nix

diff --git a/pkgs/by-name/gp/gprof2dot/package.nix b/pkgs/by-name/gp/gprof2dot/package.nix
new file mode 100644
index 000000000000..9f9c8ffb1c4f
--- /dev/null
+++ b/pkgs/by-name/gp/gprof2dot/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.gprof2dot
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1e0d4c0233d5..d0fd18ec652d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1902,8 +1902,6 @@ with pkgs;
 
   gparted-full = gparted.override { withAllTools = true; };
 
-  gprof2dot = with python3Packages; toPythonApplication gprof2dot;
-
   grails = callPackage ../development/web/grails { jdk = null; };
 
   graylog-6_0 = callPackage ../tools/misc/graylog/6.0.nix { };
