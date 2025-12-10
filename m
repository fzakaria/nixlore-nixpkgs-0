From: "Marvin Preuss" <marvin@xsteadfastx.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] golines: prevent building of the generate binary
Date: Wed, 10 Dec 2025 09:20:03 +0000
Message-ID: <469537.patch.1f8637ddcce9@nixpkgs.nixlore.dev>
In-Reply-To: <469537@nixpkgs.nixlore.dev>
References: <469537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469537/commits/1f8637ddcce9cdcbdd869abc4d3c4ee1681f8b3f
X-GitHub-Login: xsteadfastx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/golines/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/go/golines/package.nix b/pkgs/by-name/go/golines/package.nix
index 0c7a02bc81cc..2f1f7d1888c7 100644
--- a/pkgs/by-name/go/golines/package.nix
+++ b/pkgs/by-name/go/golines/package.nix
@@ -17,6 +17,10 @@ buildGoModule rec {
 
   vendorHash = "sha256-94IXh9iBAE0jJXovaElY8oFdXE6hxYg0Ww0ZEHLnEwc=";
 
+  subPackages = [
+    "."
+  ];
+
   meta = {
     description = "Golang formatter that fixes long lines";
     homepage = "https://github.com/segmentio/golines";
