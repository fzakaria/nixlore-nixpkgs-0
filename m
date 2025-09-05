From: "Wael Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ncps: enable race testing
Date: Fri, 05 Sep 2025 07:19:12 +0000
Message-ID: <440345.patch.b347afe9d99a@nixpkgs.nixlore.dev>
In-Reply-To: <440345@nixpkgs.nixlore.dev>
References: <440345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440345/commits/b347afe9d99adc7d4ce3f0ee59614d26b090c15b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d864ef8aff5948522f0fd9a2b42b7689cf370ba2)
---
 pkgs/by-name/nc/ncps/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/nc/ncps/package.nix b/pkgs/by-name/nc/ncps/package.nix
index 58c49623c9cc..640b305de913 100644
--- a/pkgs/by-name/nc/ncps/package.nix
+++ b/pkgs/by-name/nc/ncps/package.nix
@@ -22,7 +22,9 @@ let
     ];
 
     vendorHash = "sha256-5QpzU+cy14cdR5Oi2vwA+BbMSTPMXlhyq9RpzbMsRZQ=";
+
     doCheck = true;
+    checkFlags = [ "-race" ];
 
     nativeBuildInputs = [
       dbmate # used for testing
