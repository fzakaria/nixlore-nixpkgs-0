From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libsidplayfp: Ignore rc versions in passthru.updateScript
Date: Mon, 15 Dec 2025 08:20:10 +0000
Message-ID: <470955.patch.5ae0ee01fcd4@nixpkgs.nixlore.dev>
In-Reply-To: <470955@nixpkgs.nixlore.dev>
References: <470955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470955/commits/5ae0ee01fcd41c53678fc15d8720e40c02659b9d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsidplayfp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libsidplayfp/package.nix b/pkgs/by-name/li/libsidplayfp/package.nix
index 30088314bf95..b5baf81afc5e 100644
--- a/pkgs/by-name/li/libsidplayfp/package.nix
+++ b/pkgs/by-name/li/libsidplayfp/package.nix
@@ -93,6 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
     updateScript = gitUpdater {
       rev-prefix = "v";
+      ignoredVersions = "rc$";
     };
   };
 
