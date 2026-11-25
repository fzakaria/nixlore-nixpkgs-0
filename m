From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.services: export only the public functions
Date: Wed, 25 Nov 2026 19:15:10 +0000
Message-ID: <593237.patch.ba54336de280@nixpkgs.nixlore.dev>
In-Reply-To: <593237@nixpkgs.nixlore.dev>
References: <593237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593237/commits/ba54336de2804bfb7325932abb95685b44ce1574
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bare rec { } made every binding public, so a new helper could
become API by accident.
`flattenMapServicesConfigToList` appears to have no callers
outside this file, so I'm making it private.
I've checked NixOS, modular-services, home-manager, nix-darwin
(unmerged) and my WIP arion integration.
I doubt that anyone needs this, but if someone disagrees it can
be discussed.

Assisted-by: Claude Code (claude-sonnet-5-5)
Signed-off-by: Robert Hensing <robert@roberthensing.nl>
---
 lib/services/lib.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/lib/services/lib.nix b/lib/services/lib.nix
index 7c235e066802..886c1babc899 100644
--- a/lib/services/lib.nix
+++ b/lib/services/lib.nix
@@ -6,8 +6,7 @@ let
     showOption
     types
     ;
-in
-rec {
+
   flattenMapServicesConfigToList =
     f: loc: config:
     f loc config
@@ -127,4 +126,7 @@ rec {
     {
       inherit serviceSubmodule;
     };
+in
+{
+  inherit getWarnings getAssertions configure;
 }
