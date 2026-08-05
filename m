From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] minimal-bootstrap.binutils-static: restore static linking
Date: Wed, 05 Aug 2026 19:28:02 +0000
Message-ID: <549643.patch.96aae4540390@nixpkgs.nixlore.dev>
In-Reply-To: <549643@nixpkgs.nixlore.dev>
References: <549643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549643/commits/96aae4540390bb8535ebbe47a478455be05e99c1
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix
index e29e884a2dfd..92f8e2dea338 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix
@@ -33,6 +33,8 @@ let
   ];
 
   configureFlags = [
+    # otherwise the binary links dynamically and pulls gcc into the closure
+    "LDFLAGS=--static"
     "--prefix=${placeholder "out"}"
     "--build=${buildPlatform.config}"
     "--host=${hostPlatform.config}"
