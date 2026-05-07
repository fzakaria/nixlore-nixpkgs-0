From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dublin-traceroute: fix build against jsoncpp 1.9.7
Date: Thu, 07 May 2026 08:17:56 +0000
Message-ID: <517584.patch.dcf1208d33f5@nixpkgs.nixlore.dev>
In-Reply-To: <517584@nixpkgs.nixlore.dev>
References: <517584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517584/commits/dcf1208d33f579cdc9454d2350afb241c0a8f2ab
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dublin-traceroute/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/du/dublin-traceroute/package.nix b/pkgs/by-name/du/dublin-traceroute/package.nix
index 1d2159daca60..75410da09849 100644
--- a/pkgs/by-name/du/dublin-traceroute/package.nix
+++ b/pkgs/by-name/du/dublin-traceroute/package.nix
@@ -23,10 +23,10 @@ stdenv.mkDerivation {
     hash = "sha256-UJeFPVi3423Jh72fVk8QbLX1tTNAQ504xYs9HwVCkZc=";
   };
 
-  # gtest requires C++17, while dublin-traceroute requires C++11
   postPatch = ''
     substituteInPlace CMakeLists.txt \
-      --replace-fail "ENABLE_TESTING()" ""
+      --replace-fail "ENABLE_TESTING()" "" \
+      --replace-fail "-std=c++11" "-std=c++17"
   '';
 
   nativeBuildInputs = [
