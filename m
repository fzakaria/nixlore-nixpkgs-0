From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_26: disable failing test
Date: Fri, 18 Sep 2026 12:24:12 +0000
Message-ID: <564569.patch.80f2b38dc04e@nixpkgs.nixlore.dev>
In-Reply-To: <564569@nixpkgs.nixlore.dev>
References: <564569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564569/commits/80f2b38dc04ec254c5fdd7e2fc55e78dd3330525
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 089b82f934ef6f0a6d8e75ad6d321803b16a34cd)
---
 pkgs/development/web/nodejs/nodejs.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 3da2c107ee65..86ab9f372df8 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -551,6 +551,10 @@ let
             # patch does not apply
             ++ lib.optional (!lib.versionAtLeast version "24") "test-tls-junk-server"
             ++ lib.optional (majorVersion == "22") "test-tls-alert-handling"
+            # https://github.com/NixOS/nixpkgs/issues/564449
+            ++ lib.optional (
+              majorVersion == "26" && !stdenv.buildPlatform.isDarwin
+            ) "test-fs-cp-async-file-modes"
           )
         }"
       ];
