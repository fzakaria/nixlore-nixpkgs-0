From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] iverilog: disable on x86_64-darwin
Date: Wed, 24 Dec 2025 10:19:41 +0000
Message-ID: <473823.patch.b0ec07c0c169@nixpkgs.nixlore.dev>
In-Reply-To: <473823@nixpkgs.nixlore.dev>
References: <473823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473823/commits/b0ec07c0c169f9daf9a11395ff5506be02215abf
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/iv/iverilog/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/iv/iverilog/package.nix b/pkgs/by-name/iv/iverilog/package.nix
index 4c677342860d..fcec6938b08e 100644
--- a/pkgs/by-name/iv/iverilog/package.nix
+++ b/pkgs/by-name/iv/iverilog/package.nix
@@ -94,5 +94,10 @@ stdenv.mkDerivation rec {
     ];
     maintainers = with lib.maintainers; [ thoughtpolice ];
     platforms = lib.platforms.all;
+    badPlatforms = [
+      # Several tests fail with:
+      # ==> Failed - running iverilog.
+      "x86_64-darwin"
+    ];
   };
 }
