From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] workflows/eval: remove exception for devShellTools from report
Date: Thu, 16 Oct 2025 17:49:09 +0000
Message-ID: <452664.patch.d74762dabf57@nixpkgs.nixlore.dev>
In-Reply-To: <452664@nixpkgs.nixlore.dev>
References: <452664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452664/commits/d74762dabf57c2e9719b880c1d46aed96d26bdd6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These were fixed recently, so we don't need the exception anymore.

(cherry picked from commit 1c628df31939cd75540b3dfcf5b3ec988fe13ff6)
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
