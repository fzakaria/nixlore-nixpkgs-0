From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/prepare: qualify recommendation to retarget from nixos-*
Date: Mon, 26 Oct 2026 09:45:27 +0000
Message-ID: <579160.patch.e7339f127cdf@nixpkgs.nixlore.dev>
In-Reply-To: <579160@nixpkgs.nixlore.dev>
References: <579160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579160/commits/e7339f127cdfec4afdb7365f0ffbc453fd85fe20
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4708e43402eaf988c3dca5fdb40b06faacce4666)
---
 ci/github-script/prepare.ts | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/ci/github-script/prepare.ts b/ci/github-script/prepare.ts
index be08c09ee525..3425744d4853 100644
--- a/ci/github-script/prepare.ts
+++ b/ci/github-script/prepare.ts
@@ -57,11 +57,10 @@ export default async ({
 
     if (baseClassification.type.includes('channel')) {
       const { stable, version } = baseClassification
-      const correctBranch = stable ? `release-${version}` : 'master'
       const body = [
         'The `nixos-*` and `nixpkgs-*` branches are pushed to by the channel release script and should not be merged into directly.',
         '',
-        `Please target \`${correctBranch}\` instead.`,
+        `Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then target the correct branch (probably \`release-${stable ? version : '*'}\` or \`master\`) instead.`,
       ].join('\n')
 
       await postReview({ github, context, core, dry, body, reviewKey })
