From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] silverfort-client: fix envfile patch
Date: Fri, 11 Dec 2026 10:11:22 +0000
Message-ID: <600722.patch.ad854de3a157@nixpkgs.nixlore.dev>
In-Reply-To: <600722@nixpkgs.nixlore.dev>
References: <600722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600722/commits/ad854de3a157537ff5811de296cd614e668ddc7f
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Biome has been updated recently causing the envfile patch to no longer
apply.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/si/silverfort-client/dont-delete-envfile.patch | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/silverfort-client/dont-delete-envfile.patch b/pkgs/by-name/si/silverfort-client/dont-delete-envfile.patch
index d4f8ae6361a2..3770d19ac1eb 100644
--- a/pkgs/by-name/si/silverfort-client/dont-delete-envfile.patch
+++ b/pkgs/by-name/si/silverfort-client/dont-delete-envfile.patch
@@ -11,6 +11,6 @@ index 717bc39..0f354cf 100644
 -			} catch (e) {
 -				log.error(`failed to delete env file (${t})`, e.toString());
 -			}
- 			return log.info(`Env vars loaded from file. (${t}) `), { url: e, id: n };
- 		} catch (e) {
- 			log.error("failed to read from env file", e.toString());
+ 			return (
+ 				log.info(`Env vars loaded from file. (${t}) `), { url: e, id: n };
+ 			)
