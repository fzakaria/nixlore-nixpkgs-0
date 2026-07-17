From: "staticdev" <staticdev-support@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3Packages.beets: mark bpsync plugin deprecated
Date: Fri, 17 Jul 2026 11:14:44 +0000
Message-ID: <542915.patch.f9ff7e7a12be@nixpkgs.nixlore.dev>
In-Reply-To: <542915@nixpkgs.nixlore.dev>
References: <542915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542915/commits/f9ff7e7a12bedd3ff2fb5010623ba817ece72f38
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The plugin depends on the retired Beatport API and is no longer functional.

Assisted-by: Codex (GPT-5)
(cherry picked from commit bfbb7882ca10e7c1282b49daeb186bc9badd3b9f)
---
 pkgs/development/python-modules/beets/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
index 840cad8c3ff8..b2c701a5c7d3 100644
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
