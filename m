From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_24: skip failing test on darwin
Date: Sun, 12 Oct 2025 07:34:14 +0000
Message-ID: <451258.patch.2e667d8bf973@nixpkgs.nixlore.dev>
In-Reply-To: <451258@nixpkgs.nixlore.dev>
References: <451258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451258/commits/2e667d8bf97325b548394485b9d8d800b058f0d8
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/nodejs.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 758f9314947a..208ded114973 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -428,6 +428,8 @@ let
               "test-cluster-dgram-1"
               "test/sequential/test-http-server-request-timeouts-mixed.js"
             ]
+            # This is failing on newer macOS versions, no fix has yet been provided upstream:
+            ++ lib.optional (majorVersion == "24" && stdenv.buildPlatform.isDarwin) "test-cluster-dgram-1"
           )
         }"
       ];
