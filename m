From: "Claude Doppler" <longregen@opengarden.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] squid: remove knownVulnerabilities for 7.0+
Date: Wed, 06 Aug 2025 11:24:28 +0000
Message-ID: <431422.patch.4e3b5d72bdf3@nixpkgs.nixlore.dev>
In-Reply-To: <431422@nixpkgs.nixlore.dev>
References: <431422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431422/commits/4e3b5d72bdf323aa5edbed4ed572caa8b645d8ad
X-GitHub-Login: JacoMalan1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the past, it has been brought up that Squid had many security vulnerabilities
(see https://megamansec.github.io/Squid-Security-Audit/). As of version 7.0,
all of them have been solved, as tracked in their GitHub Security page:
https://github.com/squid-cache/squid/security

(cherry picked from commit f7ab04ac4306ea0331c3cb37d2e97119efe56af4)
---
 pkgs/by-name/sq/squid/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sq/squid/package.nix b/pkgs/by-name/sq/squid/package.nix
index e7d3c325e1ac..569c9f556f2e 100644
--- a/pkgs/by-name/sq/squid/package.nix
+++ b/pkgs/by-name/sq/squid/package.nix
@@ -101,8 +101,10 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
     maintainers = with maintainers; [ raskin ];
-    knownVulnerabilities = [
-      "Squid has multiple unresolved security vulnerabilities, for more information see https://megamansec.github.io/Squid-Security-Audit/"
-    ];
+    # In the past, it has been brought up that Squid had many security vulnerabilities
+    # (see https://megamansec.github.io/Squid-Security-Audit/). As of version 7.0,
+    # all of them have been solved, as tracked in their GitHub Security page:
+    # https://github.com/squid-cache/squid/security
+    knownVulnerabilities = [ ];
   };
 })
