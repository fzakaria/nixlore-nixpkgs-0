From: "Chuang Zhu" <git@chuang.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnuradioPackages.fosphor: fix build with boost 1.89
Date: Sun, 31 May 2026 13:22:28 +0000
Message-ID: <526367.patch.146deea18ea4@nixpkgs.nixlore.dev>
In-Reply-To: <526367@nixpkgs.nixlore.dev>
References: <526367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526367/commits/146deea18ea41f08e6bad56364d63e61695fd2aa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex:gpt-5.5
(cherry picked from commit c71a0e7c29c30f88dca4ebd09905e0d2b322d1fc)
---
 pkgs/development/gnuradio-modules/fosphor/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/gnuradio-modules/fosphor/default.nix b/pkgs/development/gnuradio-modules/fosphor/default.nix
index eafe57d57583..34fba81b1341 100644
--- a/pkgs/development/gnuradio-modules/fosphor/default.nix
+++ b/pkgs/development/gnuradio-modules/fosphor/default.nix
@@ -37,6 +37,12 @@ mkDerivation {
   };
   disabled = gnuradioOlder "3.9" || gnuradioAtLeast "3.11";
 
+  # Boost 1.89 removed the boost_system stub library.
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'COMPONENTS system chrono thread' 'COMPONENTS chrono thread'
+  '';
+
   nativeBuildInputs = [
     cmake
     pkg-config
