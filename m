From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Reapply "buildMozillaMach: use nss-esr for 140esr and older"
Date: Sat, 23 Aug 2025 09:04:51 +0000
Message-ID: <436130.patch.0d30edcec60c@nixpkgs.nixlore.dev>
In-Reply-To: <436130@nixpkgs.nixlore.dev>
References: <436130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436130/commits/0d30edcec60c84a608c34b16824259dd32c09db5
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 2b96c79244ded28eafb90b2f7fd2b651a627ff5f.
---
 pkgs/build-support/build-mozilla-mach/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
index 8dc3dd3b9e40..86d780979a72 100644
--- a/pkgs/build-support/build-mozilla-mach/default.nix
+++ b/pkgs/build-support/build-mozilla-mach/default.nix
@@ -575,10 +575,10 @@ buildStdenv.mkDerivation {
       (
         if (lib.versionAtLeast version "143") then
           nss_latest
-        else if (lib.versionAtLeast version "129") then
+        else if (lib.versionAtLeast version "141") then
           nss_3_114
         else
-          nss_esr # 3.90
+          nss_esr
       )
     ]
     ++ lib.optional alsaSupport alsa-lib
