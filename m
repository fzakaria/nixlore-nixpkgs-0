From: "Philip Taron" <philip@qumulo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] node-env: add nodejs.npm to buildInputs when available
Date: Tue, 17 Mar 2026 21:12:29 +0000
Message-ID: <500835.patch.d2b638e0f36d@nixpkgs.nixlore.dev>
In-Reply-To: <500835@nixpkgs.nixlore.dev>
References: <500835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500835/commits/d2b638e0f36db6c7a26644297d91e09a4b177bf2
X-GitHub-Login: PhilipTaronQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 7459fe949f29 (nodejs: make nodejs_* depend on nodejs-slim_*),
npm was split into a separate output on nodejs-slim. The passthru.pkgs
in nodejs.nix passes nodejs = self (slim) to node-env.nix, so npm was
absent from buildInputs, causing "npm: command not found" during builds.

Fix by adding nodejs.npm to buildInputs when the attribute exists.
---
 pkgs/development/node-packages/node-env.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
index 55d96e0b4a93..072350d4ae36 100644
--- a/pkgs/development/node-packages/node-env.nix
+++ b/pkgs/development/node-packages/node-env.nix
@@ -547,6 +547,7 @@ let
           python
           nodejs
         ]
+        ++ lib.optional (nodejs ? npm) nodejs.npm
         ++ lib.optional (stdenv.hostPlatform.isLinux) pkgs.util-linux
         ++ lib.optional (stdenv.hostPlatform.isDarwin) libtool
         ++ buildInputs;
@@ -669,6 +670,7 @@ let
           python
           nodejs
         ]
+        ++ lib.optional (nodejs ? npm) nodejs.npm
         ++ lib.optional (stdenv.hostPlatform.isLinux) pkgs.util-linux
         ++ lib.optional (stdenv.hostPlatform.isDarwin) libtool
         ++ buildInputs;
@@ -768,6 +770,7 @@ let
           python
           nodejs
         ]
+        ++ lib.optional (nodejs ? npm) nodejs.npm
         ++ lib.optional (stdenv.hostPlatform.isLinux) pkgs.util-linux
         ++ buildInputs;
         buildCommand = ''
