From: "staticdev" <staticdev-support@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3Packages.beets: mark bpsync plugin deprecated
Date: Tue, 14 Jul 2026 09:51:17 +0000
Message-ID: <541746.patch.bfbb7882ca10@nixpkgs.nixlore.dev>
In-Reply-To: <541746@nixpkgs.nixlore.dev>
References: <541746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541746/commits/bfbb7882ca10e7c1282b49daeb186bc9badd3b9f
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The plugin depends on the retired Beatport API and is no longer functional.

Assisted-by: Codex (GPT-5)
---
 pkgs/development/python-modules/beets/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
index 47269e66701a..9e6efcc22558 100644
--- a/pkgs/development/python-modules/beets/default.nix
+++ b/pkgs/development/python-modules/beets/default.nix
@@ -279,6 +279,8 @@ buildPythonPackage (finalAttrs: {
         bpd = { };
         bpm.testPaths = [ ];
         bpsync = {
+          # plugin retired: https://github.com/beetbox/beets/issues/3862.
+          deprecated = true;
           testPaths = [ ];
         };
         bucket = { };
