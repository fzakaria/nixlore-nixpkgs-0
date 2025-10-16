From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] workflows/eval: remove exception for devShellTools from report
Date: Thu, 16 Oct 2025 16:49:49 +0000
Message-ID: <452644.patch.1c628df31939@nixpkgs.nixlore.dev>
In-Reply-To: <452644@nixpkgs.nixlore.dev>
References: <452644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452644/commits/1c628df31939cd75540b3dfcf5b3ec988fe13ff6
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These were fixed recently, so we don't need the exception anymore.
---
 .github/workflows/eval.yml | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index daa587908f98..7e96518b590e 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -284,10 +284,6 @@ jobs:
                           diff.removed,
                           diff.changed,
                           diff.rebuilds
-                        ).filter(attr =>
-                          // Exceptions related to dev shells, which changed at some time between 2.18 and 2.24.
-                          !attr.startsWith('tests.devShellTools.nixos.') &&
-                          !attr.startsWith('tests.devShellTools.unstructuredDerivationInputEnv.')
                         )
                         if (attrs.length > 0) {
                           core.setFailed(
