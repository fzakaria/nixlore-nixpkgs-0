From: "Dilan Pauli" <dilanp12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeroclaw: enable channel-matrix feature by default
Date: Sun, 11 Oct 2026 07:20:49 +0000
Message-ID: <572726.patch.7c99aab9efc7@nixpkgs.nixlore.dev>
In-Reply-To: <572726@nixpkgs.nixlore.dev>
References: <572726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572726/commits/7c99aab9efc707675245db04cdbbbeab44a2834c
X-GitHub-Login: dilan-pauli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zeroclaw/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ze/zeroclaw/package.nix b/pkgs/by-name/ze/zeroclaw/package.nix
index 7f31ef76f098..e6b618b42775 100644
--- a/pkgs/by-name/ze/zeroclaw/package.nix
+++ b/pkgs/by-name/ze/zeroclaw/package.nix
@@ -15,6 +15,7 @@
   makeBinaryWrapper,
   which,
   nix-update-script,
+  withMatrix ? true,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zeroclaw";
@@ -35,6 +36,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "zeroclawlabs"
     "--package"
     "zerocode"
+  ]
+  ++ lib.optionals withMatrix [
+    "--features"
+    "zeroclawlabs/channel-matrix"
   ];
   cargoTestFlags = finalAttrs.cargoBuildFlags;
 
