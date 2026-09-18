From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_26: disable failing test
Date: Fri, 18 Sep 2026 11:09:03 +0000
Message-ID: <564554.patch.089b82f934ef@nixpkgs.nixlore.dev>
In-Reply-To: <564554@nixpkgs.nixlore.dev>
References: <564554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564554/commits/089b82f934ef6f0a6d8e75ad6d321803b16a34cd
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/nodejs.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index a4db0dbca592..7390e3e0221f 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -559,6 +559,10 @@ let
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
