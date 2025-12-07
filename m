From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/backport: advertise that merge bot can be used on eligible backports
Date: Sun, 07 Dec 2025 18:19:56 +0000
Message-ID: <468746.patch.b48c55eaea53@nixpkgs.nixlore.dev>
In-Reply-To: <468746@nixpkgs.nixlore.dev>
References: <468746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468746/commits/b48c55eaea53c58253637cf36baf9ad5ce00b921
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some maintainers aren't aware that the merge bot had this capability added.
This would be more prominent than the existing label.

(cherry picked from commit b4db7c63414b1ff1d35bd4ad833b7954884e51a0)
---
 .github/workflows/backport.yml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
index bcbcc73dae1f..fdfd96c9e2cc 100644
--- a/.github/workflows/backport.yml
+++ b/.github/workflows/backport.yml
@@ -61,6 +61,9 @@ jobs:
 
             Even as a non-committer, if you find that it is not acceptable, leave a comment.
 
+            > [!TIP]
+            > If you maintain all packages touched by this pull request, and they are all located under `pkgs/by-name/*`, you can comment **`@NixOS/nixpkgs-merge-bot merge`** to automatically merge this PR using the [`nixpkgs-merge-bot`](https://github.com/NixOS/nixpkgs/blob/master/ci/README.md#nixpkgs-merge-bot).
+
       - name: Log current API rate limits
         env:
           GH_TOKEN: ${{ steps.app-token.outputs.token }}
