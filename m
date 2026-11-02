From: "Aritz Beobide-Cardinal" <aritz@aritzcracker.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tzdata: Use release timestamp for "now" tests
Date: Mon, 02 Nov 2026 14:48:09 +0000
Message-ID: <582265.patch.4a6467b6a2bb@nixpkgs.nixlore.dev>
In-Reply-To: <582265@nixpkgs.nixlore.dev>
References: <582265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582265/commits/4a6467b6a2bb74a845c7130c84cad3f34f8b49f9
X-GitHub-Login: ARitz-Cracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As suggested by the man of time himself, see https://lists.iana.org/hyperkitty/list/tz@iana.org/message/WCIAEEDCPA5HT3LLJK6YQ6FH7ND5ORIK/
---
 pkgs/by-name/tz/tzdata/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/tz/tzdata/package.nix b/pkgs/by-name/tz/tzdata/package.nix
index ab57261f5d35..c74428b4fef6 100644
--- a/pkgs/by-name/tz/tzdata/package.nix
+++ b/pkgs/by-name/tz/tzdata/package.nix
@@ -115,6 +115,13 @@ stdenv.mkDerivation (finalAttrs: {
     cp tzfile.h "$dev/include/tzfile.h"
   '';
 
+  checkFlags = [
+    # Releases 2026e and 2026f fail if built on or after 2026-11-01
+    # Mitigate this and potential future issues by testing with the release timestamp
+    # See: https://lists.iana.org/hyperkitty/list/tz@iana.org/message/WCIAEEDCPA5HT3LLJK6YQ6FH7ND5ORIK/
+    "CHECK_NOW_TIMESTAMP=$$SOURCE_DATE_EPOCH"
+  ];
+
   setupHook = ./tzdata-setup-hook.sh;
 
   # PostgreSQL is sensitive to tzdata updates, because the test-suite often breaks.
