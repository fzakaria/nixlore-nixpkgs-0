From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librenms: apply patches for CVE-2025-62411 and CVE-2025-62412
Date: Tue, 28 Oct 2025 19:01:58 +0000
Message-ID: <456536.patch.8639e5e430d9@nixpkgs.nixlore.dev>
In-Reply-To: <456536@nixpkgs.nixlore.dev>
References: <456536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456536/commits/8639e5e430d99837ffffb3437298681b8139f3ec
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/librenms/librenms/security/advisories/GHSA-frc6-pwgr-c28w
https://github.com/librenms/librenms/security/advisories/GHSA-6g2v-66ch-6xmh

Not-cherry-picked-because: changelogs of recent versions mention breaking changes
---
 pkgs/by-name/li/librenms/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/li/librenms/package.nix b/pkgs/by-name/li/librenms/package.nix
index d5f06af9a804..3190a943c167 100644
--- a/pkgs/by-name/li/librenms/package.nix
+++ b/pkgs/by-name/li/librenms/package.nix
@@ -46,6 +46,18 @@ phpPackage.buildComposerProject2 rec {
       url = "https://github.com/librenms/librenms/commit/ec89714d929ef0cf2321957ed9198b0f18396c81.patch";
       hash = "sha256-UJy0AZXpvowvjSnJy7m4Z5JPoYWjydUg1R+jz/Pl1s0=";
     })
+    (fetchpatch {
+      # https://github.com/advisories/GHSA-frc6-pwgr-c28w
+      name = "CVE-2025-62411.patch";
+      url = "https://github.com/librenms/librenms/commit/706a77085f4d5964f7de9444208ef707e1f79450.patch";
+      hash = "sha256-egltEZEg8yn+JCe/rlpxMuVMBbRgruIwR5y9aNwjrGg=";
+    })
+    (fetchpatch {
+      # https://github.com/advisories/GHSA-6g2v-66ch-6xmh
+      name = "CVE-2025-62412.patch";
+      url = "https://github.com/librenms/librenms/commit/d9ec1d500b71b5ad268c71c0d1fde323da70c694.patch";
+      hash = "sha256-DIE92KEegRoZNGSEr5VcbG0NQXNZbaKi0DeIBAyn608=";
+    })
   ];
 
   php = phpPackage;
