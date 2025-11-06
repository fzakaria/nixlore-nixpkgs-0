From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ci/github-script/reviewers: add TODO about future optimization
Date: Thu, 06 Nov 2025 15:59:37 +0000
Message-ID: <459184.patch.eeb3971911bf@nixpkgs.nixlore.dev>
In-Reply-To: <459184@nixpkgs.nixlore.dev>
References: <459184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459184/commits/eeb3971911bf05d35684cd506e6338a0f98de8c8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We still use a few too many API requests by checking team members for
collaborator status - we can improve on that in the future.

(cherry picked from commit 17199e5ff6d970c47338c22b07e5e39e305f2a8b)
---
 ci/github-script/reviewers.js | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/ci/github-script/reviewers.js b/ci/github-script/reviewers.js
index eefa87e36d65..07a77a5fec0d 100644
--- a/ci/github-script/reviewers.js
+++ b/ci/github-script/reviewers.js
@@ -75,6 +75,9 @@ async function handleReviewers({
   const reviewers = (
     await Promise.all(
       Array.from(new_reviewers, async (username) => {
+        // TODO: Restructure this file to only do the collaborator check for those users
+        // who were not already part of a team. Being a member of a team makes them
+        // collaborators by definition.
         try {
           await github.rest.repos.checkCollaborator({
             ...context.repo,
