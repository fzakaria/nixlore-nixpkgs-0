From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/28] nodejs: specify meta.identifiers.cpeParts
Date: Wed, 30 Sep 2026 15:15:33 +0000
Message-ID: <568700.patch.13da93dd8c23@nixpkgs.nixlore.dev>
In-Reply-To: <568700@nixpkgs.nixlore.dev>
References: <568700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568700/commits/13da93dd8c23688cec4d89e76e4da35b600a01cc
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/nodejs.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 5d5f8d45efd6..eb4ac5fb1467 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -713,6 +713,13 @@ let
           !canExecute && !canEmulate && (stdenv.buildPlatform.parsed.cpu != stdenv.hostPlatform.parsed.cpu);
         mainProgram = "node";
         knownVulnerabilities = lib.optional (lib.versionOlder version "22") "This NodeJS release has reached its end of life. See https://nodejs.org/en/about/releases/.";
+        identifiers.cpeParts = {
+          vendor = "nodejs";
+          product = "node.js";
+          inherit (finalAttrs) version;
+          update = "*";
+          edition = "-";
+        };
       };
 
       passthru.python = python; # to ensure nodeEnv uses the same version
