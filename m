From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tsm-client: fix src hash after silent update
Date: Wed, 02 Sep 2026 06:32:57 +0000
Message-ID: <559019.patch.f88ac4fade8b@nixpkgs.nixlore.dev>
In-Reply-To: <559019@nixpkgs.nixlore.dev>
References: <559019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559019/commits/f88ac4fade8b232ccecd4ef3a260a87869c54cca
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the current content of `meta.downloadPage`,
the youngest update of `tsm-client` happened "2026/07/31".
We applied that update to nixpkgs one day later, with
https://github.com/NixOS/nixpkgs/commit/027a9b289dd8ec02a57a1753d6201f698ab40bdb

A few days ago I observed that the hash no longer matches.
The download `url` of the `src` of course didn't change,
and no update/release/anything was announced.
However, from looking at the directory of the download `url`:
https://public.dhe.ibm.com/storage/tivoli-storage-management/maintenance/client/v8r2/Linux/LinuxX86/BA/v822/
one observes that the "Last modified" date
of all files got bumped to "2026-08-24".
The "..README.." files in that directory
contain no explanation of this silent update.

I feel a bit uneasy about such a silent update.
On the other hand, this is closed-source software,
so there seems to be no risk that didn't exist before.
---
 pkgs/by-name/ts/tsm-client/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ts/tsm-client/package.nix b/pkgs/by-name/ts/tsm-client/package.nix
index 7ec3ee030f94..044c04614c15 100644
--- a/pkgs/by-name/ts/tsm-client/package.nix
+++ b/pkgs/by-name/ts/tsm-client/package.nix
@@ -96,7 +96,7 @@ let
     version = "8.2.2.0";
     src = fetchurl {
       url = mkSrcUrl finalAttrs.version;
-      hash = "sha512-cK0IL3D5IDJmN9SKIHDXB5wcO6vPtn7XwHVq3dEgg3feZS8FhE62wZopLQoGLYKg11kz34JVOqBtfouthZWbUA==";
+      hash = "sha512-nxfwYyQ3jlwZxgfiXN5APb2lr+UlJgYX5IFUZxExuZbS518qQHMWFR+4BJEgMmsdIIg2Ic9QVXA+p89z4dJspA==";
     };
     inherit meta passthru;
 
