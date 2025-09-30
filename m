From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] fetchurl: disable gssSupport on cygwin
Date: Tue, 30 Sep 2025 16:24:36 +0000
Message-ID: <447520.patch.59cfee00cd7c@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/59cfee00cd7c8ebff21241a5ed815e6ef7109c83
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8a26101591ee..21444a8ec641 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -611,7 +611,9 @@ with pkgs;
           # So turn gssSupport off there, and on Windows.
           # On other platforms, keep the previous value.
           gssSupport =
-            if stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isWindows then
+            if
+              stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isWindows || stdenv.hostPlatform.isCygwin
+            then
               false
             else
               old.gssSupport or true; # `? true` is the default
