From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frigate: Remove BASE_PATH from webmanifest
Date: Sat, 07 Feb 2026 02:59:41 +0000
Message-ID: <487825.patch.b376ab61faa0@nixpkgs.nixlore.dev>
In-Reply-To: <487825@nixpkgs.nixlore.dev>
References: <487825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487825/commits/b376ab61faa0d26e9ff4ffc7f98bb22db0d3cb4e
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just as we do elsewhere, needs to be removed from here to work correctly
with the Frigate NixOS module.

Without this, the webmanifest (at least on iOS Safari) is mostly ignored
and does not get standalone UI etc.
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
