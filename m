From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apbs: fix build
Date: Fri, 23 Jan 2026 13:39:28 +0000
Message-ID: <483075.patch.b8b05a9010da@nixpkgs.nixlore.dev>
In-Reply-To: <483075@nixpkgs.nixlore.dev>
References: <483075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483075/commits/b8b05a9010da29518fd5c1ae9edcb76e833a21a1
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apbs/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ap/apbs/package.nix b/pkgs/by-name/ap/apbs/package.nix
index 19137459d854..4a7a06f18292 100644
--- a/pkgs/by-name/ap/apbs/package.nix
+++ b/pkgs/by-name/ap/apbs/package.nix
@@ -27,6 +27,9 @@ let
       cmake
     ];
 
+    # Required for gcc-15 compatibility
+    env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
     cmakeFlags = [
       "-DBLAS_LIBRARIES=${blas}/lib"
       "-DBLA_STATIC=OFF"
