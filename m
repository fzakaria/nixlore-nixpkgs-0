From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nodejs_24: skip failing test on darwin
Date: Fri, 10 Oct 2025 18:24:18 +0000
Message-ID: <450750.patch.1f007fba8fd7@nixpkgs.nixlore.dev>
In-Reply-To: <450750@nixpkgs.nixlore.dev>
References: <450750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450750/commits/1f007fba8fd73dbd70cb25550c1e1ec114274815
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2e667d8bf97325b548394485b9d8d800b058f0d8)
---
 pkgs/development/web/nodejs/nodejs.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index fd84c71c0159..04b3bbda97cc 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -442,6 +442,8 @@ let
             ]
             # Those are annoyingly flaky, but not enough to be marked as such upstream.
             ++ lib.optional (majorVersion == "22") "test-child-process-stdout-flush-exit"
+            # This is failing on newer macOS versions, no fix has yet been provided upstream:
+            ++ lib.optional (majorVersion == "24" && stdenv.buildPlatform.isDarwin) "test-cluster-dgram-1"
           )
         }"
       ];
