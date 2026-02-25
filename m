From: "Vladimir Panteleev" <git@cy.md>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] streamripper: fix build
Date: Wed, 25 Feb 2026 19:49:17 +0000
Message-ID: <494133.patch.23b4dccd4f09@nixpkgs.nixlore.dev>
In-Reply-To: <494133@nixpkgs.nixlore.dev>
References: <494133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494133/commits/23b4dccd4f09a6dee9fe900d04a2a953b2a7f1b9
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/streamripper/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/st/streamripper/package.nix b/pkgs/by-name/st/streamripper/package.nix
index 0ce9845ea31e..ae1a34c83b9a 100644
--- a/pkgs/by-name/st/streamripper/package.nix
+++ b/pkgs/by-name/st/streamripper/package.nix
@@ -35,6 +35,13 @@ stdenv.mkDerivation rec {
       patch = "873964-http";
       hash = "sha256-D6koUCbnJHtRuq2zZy9VrxymuGXN1COacbQhphgB8qo=";
     })
+    # fix build with gcc 15
+    (fetchDebianPatch {
+      inherit pname version;
+      debianRevision = "4";
+      patch = "1097944-gcc15";
+      hash = "sha256-yBFDxd2sNlavQDmg/MCORFdpJY8p1Lzo131T4sBby5g=";
+    })
     # fix SR_ERROR_INVALID_METADATA caused by HTTP chunking
     # (https://sourceforge.net/p/streamripper/bugs/193/#6a82)
     (fetchpatch {
