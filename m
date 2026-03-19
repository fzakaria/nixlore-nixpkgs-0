From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frigate: Remove BASE_PATH from webmanifest
Date: Thu, 19 Mar 2026 01:32:33 +0000
Message-ID: <501194.patch.2e8e4faafdaa@nixpkgs.nixlore.dev>
In-Reply-To: <501194@nixpkgs.nixlore.dev>
References: <501194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501194/commits/2e8e4faafdaa580d1924e598e300e90cc020aea2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just as we do elsewhere, needs to be removed from here to work correctly
with the Frigate NixOS module.

Without this, the webmanifest (at least on iOS Safari) is mostly ignored
and does not get standalone UI etc.

(cherry picked from commit b376ab61faa0d26e9ff4ffc7f98bb22db0d3cb4e)
---
 pkgs/by-name/fr/frigate/web.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fr/frigate/web.nix b/pkgs/by-name/fr/frigate/web.nix
index 4d355f864cb5..b6f6e48b4260 100644
--- a/pkgs/by-name/fr/frigate/web.nix
+++ b/pkgs/by-name/fr/frigate/web.nix
@@ -14,6 +14,8 @@ buildNpmPackage {
   postPatch = ''
     substituteInPlace package.json \
       --replace-fail "--base=/BASE_PATH/" ""
+    substituteInPlace site.webmanifest \
+      --replace-fail '/BASE_PATH/' '/'
 
     substituteInPlace \
       src/pages/Exports.tsx \
