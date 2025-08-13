From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ci/github-script/commits: clarify comments
Date: Wed, 13 Aug 2025 12:59:48 +0000
Message-ID: <433387.patch.2f8ed18c97af@nixpkgs.nixlore.dev>
In-Reply-To: <433387@nixpkgs.nixlore.dev>
References: <433387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433387/commits/2f8ed18c97af8c4c829bb0cdbdec99ee057a758f
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Splits the "occasionally" case into two, depending on whether the commit
has a diff or was not cherry-picked at all. Prepares the next commit,
where these are conditionally shown only.
---
 ci/github-script/check-cherry-picks.md | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/ci/github-script/check-cherry-picks.md b/ci/github-script/check-cherry-picks.md
index 1b214b28eaa7..cda9936d6e30 100644
--- a/ci/github-script/check-cherry-picks.md
+++ b/ci/github-script/check-cherry-picks.md
@@ -5,6 +5,11 @@ Some of the commits in this PR require the author's and reviewer's attention.
 Please follow the [backporting guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests) and cherry-pick with the `-x` flag.
 This requires changes to the unstable `master` and `staging` branches first, before backporting them.
 
-Occasionally, it is not possible to cherry-pick exactly the same patch.
-This most frequently happens when resolving merge conflicts or when updating minor versions of packages which have already advanced to the next major on unstable.
+Occasionally, commits are not cherry-picked at all, for example when updating minor versions of packages which have already advanced to the next major on unstable.
+These commits can optionally be marked with a `Not-cherry-picked-because: <reason>` footer.
+
+Sometimes it is not possible to cherry-pick exactly the same patch.
+This most frequently happens when resolving merge conflicts.
+The range-diff will help to review the resolution of conflicts.
+
 If you need to merge this PR despite the warnings, please [dismiss](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/reviewing-changes-in-pull-requests/dismissing-a-pull-request-review) this review shortly before merging.
