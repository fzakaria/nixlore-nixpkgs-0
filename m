From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] abseil-cpp: add dev output
Date: Mon, 05 Jan 2026 17:26:50 +0000
Message-ID: <477221.patch.2fe0aea20b61@nixpkgs.nixlore.dev>
In-Reply-To: <477221@nixpkgs.nixlore.dev>
References: <477221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477221/commits/2fe0aea20b614595f66044e5a534f29bed0d7a3d
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shaves off around 5 MiBs from the main output.

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/ab/abseil-cpp/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ab/abseil-cpp/package.nix b/pkgs/by-name/ab/abseil-cpp/package.nix
index a264041af441..5419ae381c67 100644
--- a/pkgs/by-name/ab/abseil-cpp/package.nix
+++ b/pkgs/by-name/ab/abseil-cpp/package.nix
@@ -19,6 +19,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-SCQDORhmJmTb0CYm15zjEa7dkwc+lpW2s1d4DsMRovI=";
   };
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   cmakeFlags = [
     (lib.cmakeBool "ABSL_BUILD_TEST_HELPERS" true)
     (lib.cmakeBool "ABSL_USE_EXTERNAL_GOOGLETEST" true)
