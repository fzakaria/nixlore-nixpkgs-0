From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] workflows/eval: run misc job with same merge commit
Date: Wed, 20 Aug 2025 13:22:32 +0000
Message-ID: <435265.patch.19d5d69dc958@nixpkgs.nixlore.dev>
In-Reply-To: <435265@nixpkgs.nixlore.dev>
References: <435265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435265/commits/19d5d69dc958bf36661b17f7b31506c6c367bc3e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was an oversight when we introduced the ability for
`get-merge-commit` to take the pre-computed sha as input.

(cherry picked from commit f5c5bc25ea407de260a89800e59066713bd8d2be)
---
 .github/workflows/eval.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index 53ad022a559f..a89f2e4d5f9b 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -378,6 +378,7 @@ jobs:
       - name: Check if the PR can be merged and checkout the merge commit
         uses: ./.github/actions/get-merge-commit
         with:
+          mergedSha: ${{ inputs.mergedSha }}
           merged-as-untrusted: true
 
       - name: Install Nix
