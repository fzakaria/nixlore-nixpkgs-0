From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pretix: force recommended proxy settings off
Date: Wed, 25 Nov 2026 18:19:04 +0000
Message-ID: <593209.patch.a55769cc1d87@nixpkgs.nixlore.dev>
In-Reply-To: <593209@nixpkgs.nixlore.dev>
References: <593209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593209/commits/a55769cc1d872d8be6fcb4e04b5a577312e96817
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicate headers can result in HTTP 400, so global recommended proxy
settings in nginx can break Pretix.

Fixes: #593145
(cherry picked from commit ed4e1c4f1990177f0b53cc2d7ec967bdf28b0f7a)
---
 nixos/modules/services/web-apps/pretix.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/pretix.nix b/nixos/modules/services/web-apps/pretix.nix
index 4d95477eeee4..735833e13756 100644
--- a/nixos/modules/services/web-apps/pretix.nix
+++ b/nixos/modules/services/web-apps/pretix.nix
@@ -446,6 +446,7 @@ in
                 proxy_set_header X-Forwarded-For $remote_addr;
                 proxy_set_header X-Forwarded-Proto $scheme;
               '';
+              recommendedProxySettings = false;
             };
             "/media/" = {
               alias = "${cfg.settings.pretix.datadir}/media/";
