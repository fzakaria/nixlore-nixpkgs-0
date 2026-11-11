From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "python3Packages.posthog: mark broken"
Date: Wed, 11 Nov 2026 19:39:30 +0000
Message-ID: <586879.patch.15ae79581a5c@nixpkgs.nixlore.dev>
In-Reply-To: <586879@nixpkgs.nixlore.dev>
References: <586879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586879/commits/15ae79581a5cc481d1489da6ab712d7230204cee
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 7d2d1cfd069be85ac8a20d727e15bc2fc290deaf.
---
 pkgs/development/python-modules/posthog/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/posthog/default.nix b/pkgs/development/python-modules/posthog/default.nix
index 482c609ad659..e9d28b593cbd 100644
--- a/pkgs/development/python-modules/posthog/default.nix
+++ b/pkgs/development/python-modules/posthog/default.nix
@@ -76,7 +76,6 @@ buildPythonPackage (finalAttrs: {
   ];
 
   meta = {
-    broken = lib.versionAtLeast mcp.version "2";
     description = "Module for interacting with PostHog";
     homepage = "https://github.com/PostHog/posthog-python";
     changelog = "https://github.com/PostHog/posthog-python/blob/${finalAttrs.src.tag}/posthog/CHANGELOG.md";
