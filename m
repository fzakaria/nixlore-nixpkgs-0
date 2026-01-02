From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monotone: fix build of temporarily-vendored botan2 with fresher C++
Date: Fri, 02 Jan 2026 03:04:01 +0000
Message-ID: <476107.patch.86ef2eb3c694@nixpkgs.nixlore.dev>
In-Reply-To: <476107@nixpkgs.nixlore.dev>
References: <476107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476107/commits/86ef2eb3c694cc30dc3a27c8bade21364bf98a2c
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/monotone/botan2.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/version-management/monotone/botan2.nix b/pkgs/applications/version-management/monotone/botan2.nix
index 0c89c5f7bf1f..e97561f0a058 100644
--- a/pkgs/applications/version-management/monotone/botan2.nix
+++ b/pkgs/applications/version-management/monotone/botan2.nix
@@ -33,6 +33,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-3+6g4KbybWckxK8B2pp7iEh62y2Bunxy/K9S21IsmtQ=";
   };
 
+  postPatch = ''
+    sed -e '1i#include <cstdint>' -i src/cli/cli.h
+  '';
+
   nativeBuildInputs = [
     python3
     docutils
