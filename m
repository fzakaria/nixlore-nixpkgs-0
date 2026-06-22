From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valgrind: backport x86_64-unknown-linux-musl fix
Date: Mon, 22 Jun 2026 20:17:18 +0000
Message-ID: <534368.patch.7ac506e79fd1@nixpkgs.nixlore.dev>
In-Reply-To: <534368@nixpkgs.nixlore.dev>
References: <534368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534368/commits/7ac506e79fd11a772a8326c4cd40478508bb032e
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: 4f72341536ca ("valgrind: 3.26.0 -> 3.27.0")
---
 pkgs/by-name/va/valgrind/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/va/valgrind/package.nix b/pkgs/by-name/va/valgrind/package.nix
index 4d09b6c7acd8..25bc383f0ecb 100644
--- a/pkgs/by-name/va/valgrind/package.nix
+++ b/pkgs/by-name/va/valgrind/package.nix
@@ -30,6 +30,11 @@ stdenv.mkDerivation rec {
       url = "https://bugsfiles.kde.org/attachment.cgi?id=186451";
       hash = "sha256-IGmyHwwGoy00hcz3XxQSDcwcU8zHLBJ9dfqTvWDQ520=";
     })
+    (fetchpatch {
+      name = "reallocarray-test-musl.patch";
+      url = "https://sourceware.org/git/?p=valgrind.git;a=patch;h=991961ece87e4cdc0771a05c956c55baa437bb07";
+      hash = "sha256-U16384rLXMhLE5Em9z8FKYbshPlnq8l9ejC2+epL7M4=";
+    })
 
     # Fix build on armv7l.
     # see also https://bugs.kde.org/show_bug.cgi?id=454346
