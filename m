From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: Clarify requirements to add maintainers to packages
Date: Fri, 10 Apr 2026 23:52:51 +0000
Message-ID: <508793.patch.1352d13129b4@nixpkgs.nixlore.dev>
In-Reply-To: <508793@nixpkgs.nixlore.dev>
References: <508793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508793/commits/1352d13129b4f70f86ddda113d5e6e8e3ec22df0
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change makes it explicit that adding new maintainers to packages
has real world implications and hence requires special reviewer
attention.

Context: https://github.com/NixOS/nixpkgs/pull/508528
---
 doc/stdenv/meta.chapter.md | 2 +-
 maintainers/README.md      | 9 +++++++++
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
index 63d9d24ab8db..651c54a59aeb 100644
--- a/doc/stdenv/meta.chapter.md
+++ b/doc/stdenv/meta.chapter.md
@@ -95,7 +95,7 @@ For details, see [Source provenance](#sec-meta-sourceProvenance).
 
 ### `maintainers` {#var-meta-maintainers}
 
-A list of the maintainers of this Nix expression. Maintainers are defined in [`nixpkgs/maintainers/maintainer-list.nix`](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix). There is no restriction to becoming a maintainer, just add yourself to that list in a separate commit titled “maintainers: add alice” in the same pull request, and reference maintainers with `maintainers = with lib.maintainers; [ alice bob ]`.
+A list of the maintainers of this Nix expression. Maintainers are defined in [`nixpkgs/maintainers/maintainer-list.nix`](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix). To become a maintainer, add yourself to that list in a separate commit titled “maintainers: add alice” in the same pull request, and reference maintainers with `maintainers = with lib.maintainers; [ alice bob ]`. Additions to `meta.maintainers` are privileged changes and should follow the maintainer policy in [`maintainers/README.md`](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#how-to-become-a-maintainer).
 
 ### `teams` {#var-meta-teams}
 
diff --git a/maintainers/README.md b/maintainers/README.md
index 4c3e5cff9c2a..a4d69fd25eb9 100644
--- a/maintainers/README.md
+++ b/maintainers/README.md
@@ -31,6 +31,15 @@ Commit access to the Nixpkgs repository is not required for that.
 
 In order to do so, add yourself to the [`maintainer-list.nix`](./maintainer-list.nix), and then to the desired package's `meta.maintainers` list, and send a PR with the changes.
 
+Adding someone to `meta.maintainers` is not a simple mechanical change, even for packages that currently have no maintainers.
+Maintainers can use the [nixpkgs-merge-bot](../ci/README.md#nixpkgs-merge-bot) to merge certain pull requests for packages they maintain, including their own backports, so maintainer additions grant real privileges and must be reviewed accordingly.
+
+Reviewers and committers are responsible for making sure maintainer additions receive deliberate review before merging.
+If the package already has maintainers, that includes making sure the current maintainers are notified on the PR and given a reasonable chance to support or object to the addition before merging.
+For most packages, that means waiting at least a week, just like for other non-endorsed changes affecting a maintained package.
+Lack of response after a reasonable waiting period should not block the PR by itself; reviewers and committers may move forward if the addition otherwise received adequate review.
+For sensitive packages, such as security-critical or core infrastructure packages, special attention may be needed and the appropriate level of review should be negotiated with the existing maintainers or relevant teams when possible.
+
 If you're adding yourself as a maintainer as part of another PR (in which you become a maintainer of a package, for example), make your change to
 `maintainer-list.nix` in a separate commit titled `maintainers: add <handle>`.
 
