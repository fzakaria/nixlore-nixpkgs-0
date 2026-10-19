From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] firefoxpwa-unwrapped: add updateScript
Date: Mon, 19 Oct 2026 07:23:28 +0000
Message-ID: <575865.patch.015badbad76c@nixpkgs.nixlore.dev>
In-Reply-To: <575865@nixpkgs.nixlore.dev>
References: <575865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575865/commits/015badbad76c65f6406690dd6e8c35723fc2f574
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firefoxpwa-unwrapped/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fi/firefoxpwa-unwrapped/package.nix b/pkgs/by-name/fi/firefoxpwa-unwrapped/package.nix
index ceec2b951ac8..b1fddffe7f16 100644
--- a/pkgs/by-name/fi/firefoxpwa-unwrapped/package.nix
+++ b/pkgs/by-name/fi/firefoxpwa-unwrapped/package.nix
@@ -8,6 +8,7 @@
   rustPlatform,
 
   firefox-unwrapped,
+  nix-update-script,
   nixosTests,
   openssl,
   pkg-config,
@@ -91,6 +92,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   passthru = {
+    updateScript = nix-update-script { };
     tests.firefoxpwa = nixosTests.firefoxpwa;
     binaryName = "firefoxpwa";
     applicationName = "firefoxpwa";
