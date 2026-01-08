From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openroad: fix build with gcc15
Date: Thu, 08 Jan 2026 10:25:33 +0000
Message-ID: <478024.patch.0a17916fff3c@nixpkgs.nixlore.dev>
In-Reply-To: <478024@nixpkgs.nixlore.dev>
References: <478024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478024/commits/0a17916fff3cacfc9e05592684f309bbd81b4a46
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openroad/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/op/openroad/package.nix b/pkgs/by-name/op/openroad/package.nix
index 33f61e9271f3..c6c251bc0053 100644
--- a/pkgs/by-name/op/openroad/package.nix
+++ b/pkgs/by-name/op/openroad/package.nix
@@ -96,6 +96,9 @@ stdenv.mkDerivation rec {
     patchShebangs --build etc/find_messages.py
     # Disable two tests that are failing curently.
     sed 's/^.*partition_gcd/# \0/g' -i src/par/test/CMakeLists.txt
+    # fix build with gcc15
+    sed -e '39i #include <cstdint>' -i src/gpl/src/placerBase.h
+    sed -e '37i #include <cstdint>' -i src/gpl/src/routeBase.h
   '';
 
   cmakeFlags = [
