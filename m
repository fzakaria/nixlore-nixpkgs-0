From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] squeekboard: fix build with rust 1.99
Date: Sun, 29 Nov 2026 13:59:15 +0000
Message-ID: <595041.patch.5f884ca47fcd@nixpkgs.nixlore.dev>
In-Reply-To: <595041@nixpkgs.nixlore.dev>
References: <595041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595041/commits/5f884ca47fcdb4461c79053a9597c11423d78bb3
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/squeekboard/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sq/squeekboard/package.nix b/pkgs/by-name/sq/squeekboard/package.nix
index 57b73ca6d14c..6c73f6f49489 100644
--- a/pkgs/by-name/sq/squeekboard/package.nix
+++ b/pkgs/by-name/sq/squeekboard/package.nix
@@ -43,6 +43,10 @@ stdenv.mkDerivation rec {
       url = "https://gitlab.gnome.org/World/Phosh/squeekboard/-/commit/82c754a92807ffa851defd59dea99bee652a2b2b.patch";
       hash = "sha256-JmAWpNRkLL08LiDTHHV7le9mrzzBqipDaEhgq772m+M=";
     })
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/World/Phosh/squeekboard/-/commit/b2904f20c036aab778c789a7465095642545d606.patch";
+      hash = "sha256-P77c7IRrUsFSpwLg0MF+WN/Od4X08UuZ2y2lvcTRwtQ=";
+    })
   ];
 
   cargoDeps = rustPlatform.fetchCargoVendor {
