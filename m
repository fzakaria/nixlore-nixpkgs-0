From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] makeSetupHook: remove 3 year old eval warning
Date: Mon, 09 Nov 2026 03:05:55 +0000
Message-ID: <585240.patch.30e546c284da@nixpkgs.nixlore.dev>
In-Reply-To: <585240@nixpkgs.nixlore.dev>
References: <585240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585240/commits/30e546c284da4659606342cc020fea135e42ed95
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably time for this to go.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/build-support/trivial-builders/default.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 837881e19fb2..dcd69ab5f1dc 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -791,14 +791,9 @@ rec {
           inherit depsTargetTargetPropagated;
           inherit propagatedBuildInputs;
           inherit propagatedNativeBuildInputs;
+          inherit passthru;
           strictDeps = true;
           __structuredAttrs = true;
-          # TODO 2023-01, no backport: simplify to inherit passthru;
-          passthru =
-            passthru
-            // optionalAttrs (substitutions ? passthru) (
-              warn "makeSetupHook (name = ${lib.strings.escapeNixString name}): `substitutions.passthru` is deprecated. Please set `passthru` directly." substitutions.passthru
-            );
         }
       )
       (
