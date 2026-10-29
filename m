From: "Noodlez1232" <ghacc@nathanielbarragan.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] romm: fix import errors
Date: Thu, 29 Oct 2026 19:15:43 +0000
Message-ID: <580640.patch.4ba1433a42f1@nixpkgs.nixlore.dev>
In-Reply-To: <580640@nixpkgs.nixlore.dev>
References: <580640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580640/commits/4ba1433a42f1e91c8750852f10dff29e2f9469d6
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of RomM 5.4.0, it no longer uses httpx but httpx2 for its http
library.

It has also added the apprise library as a part of its dependencies.

fixes: #580387
---
 pkgs/by-name/ro/romm/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/romm/package.nix b/pkgs/by-name/ro/romm/package.nix
index 61ad5bc813a6..acb0a5c456cc 100644
--- a/pkgs/by-name/ro/romm/package.nix
+++ b/pkgs/by-name/ro/romm/package.nix
@@ -97,6 +97,7 @@ stdenvNoCC.mkDerivation (
           aiohttp
           alembic
           anyio
+          apprise
           asyncssh
           authlib
           bcrypt
@@ -107,7 +108,7 @@ stdenvNoCC.mkDerivation (
           fastapi
           fastapi-pagination
           gunicorn
-          httpx
+          httpx2
           itsdangerous
           jinja2
           joserfc
