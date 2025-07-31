From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] windows.w32api: Bring meta block up to snuff
Date: Thu, 31 Jul 2025 19:51:11 +0000
Message-ID: <429938.patch.714065521e9c@nixpkgs.nixlore.dev>
In-Reply-To: <429938@nixpkgs.nixlore.dev>
References: <429938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429938/commits/714065521e9ca9eea0e51fef8778c933f2b8072e
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/windows/w32api/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/windows/w32api/default.nix b/pkgs/os-specific/windows/w32api/default.nix
index e36833852566..be4b21bca0f4 100644
--- a/pkgs/os-specific/windows/w32api/default.nix
+++ b/pkgs/os-specific/windows/w32api/default.nix
@@ -13,9 +13,14 @@ stdenv.mkDerivation rec {
     sha256 = "09rhnl6zikmdyb960im55jck0rdy5z9nlg3akx68ixn7khf3j8wb";
   };
 
+  dontStrip = true;
+
   meta = {
-    platforms = lib.platforms.windows;
+    description = "Core win32 headers and libraries for MinGW";
+    downloadPage = "https://sourceforge.net/projects/mingw/files/MinGW/Base/w32api/";
+    license = lib.licenses.publicDomain;
+    maintainers = [ lib.maintainers.RossSmyth ];
+    platforms = lib.intersectLists lib.platforms.windows lib.platforms.x86;
+    teams = [ lib.teams.windows ];
   };
-
-  dontStrip = true;
 }
