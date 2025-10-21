From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chrome-pak-customizer: fix build with cmake4
Date: Tue, 21 Oct 2025 08:07:40 +0000
Message-ID: <454129.patch.7a9cf477c4d4@nixpkgs.nixlore.dev>
In-Reply-To: <454129@nixpkgs.nixlore.dev>
References: <454129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454129/commits/7a9cf477c4d4b08fe5bb4ce781a73af0bb2b9535
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chrome-pak-customizer/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ch/chrome-pak-customizer/package.nix b/pkgs/by-name/ch/chrome-pak-customizer/package.nix
index 26f5711143f6..4788ec02120a 100644
--- a/pkgs/by-name/ch/chrome-pak-customizer/package.nix
+++ b/pkgs/by-name/ch/chrome-pak-customizer/package.nix
@@ -34,6 +34,11 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.8)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
   meta = {
     description = "Simple batch tool to customize pak files in chrome or chromium-based browser";
     homepage = "https://github.com/myfreeer/chrome-pak-customizer";
