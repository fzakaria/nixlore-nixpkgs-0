From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mingw-w64-headers: fix update script
Date: Mon, 23 Feb 2026 15:29:32 +0000
Message-ID: <493364.patch.ae9089379a71@nixpkgs.nixlore.dev>
In-Reply-To: <493364@nixpkgs.nixlore.dev>
References: <493364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493364/commits/ae9089379a716211cd74793995351ffa206fe2d2
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/windows/mingw-w64/update.nu | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/windows/mingw-w64/update.nu b/pkgs/os-specific/windows/mingw-w64/update.nu
index 4862aae5e37e..7bf26ffa38f5 100755
--- a/pkgs/os-specific/windows/mingw-w64/update.nu
+++ b/pkgs/os-specific/windows/mingw-w64/update.nu
@@ -43,9 +43,9 @@ def main [] {
   # Extract the newest version out of the URL
   let new_version = $newest
     | split column /
-    | get column4.0
-    | split column -
     | get column3.0
+    | split column -
+    | get column2.0
     | str replace .tar.bz2 ""
     | str trim -c v
 
