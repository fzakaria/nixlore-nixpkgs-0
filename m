From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valgrind: fix build for Glibc
Date: Mon, 03 Nov 2025 08:25:32 +0000
Message-ID: <458027.patch.4754a31af511@nixpkgs.nixlore.dev>
In-Reply-To: <458027@nixpkgs.nixlore.dev>
References: <458027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458027/commits/4754a31af5118d360f7915012d63bd2b9dbed0ee
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add missing include.

Fixes: 2878a4f05245 ("valgrind: fix build for musl")
Closes: https://github.com/NixOS/nixpkgs/pull/457933
---
 pkgs/by-name/va/valgrind/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/valgrind/package.nix b/pkgs/by-name/va/valgrind/package.nix
index 135d600fd03a..bb420e060fac 100644
--- a/pkgs/by-name/va/valgrind/package.nix
+++ b/pkgs/by-name/va/valgrind/package.nix
@@ -27,8 +27,8 @@ stdenv.mkDerivation rec {
     })
     # https://bugs.kde.org/show_bug.cgi?id=511548
     (fetchpatch {
-      url = "https://bugsfiles.kde.org/attachment.cgi?id=186435";
-      hash = "sha256-Ifsg3Hr78umZR5nwy9DOY8bB59wp8EtV+fYm+h8sk9k=";
+      url = "https://bugsfiles.kde.org/attachment.cgi?id=186451";
+      hash = "sha256-IGmyHwwGoy00hcz3XxQSDcwcU8zHLBJ9dfqTvWDQ520=";
     })
 
     # Fix build on armv7l.
