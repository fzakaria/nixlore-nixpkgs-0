From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script: Change committers link in merge-bot checklist
Date: Sun, 29 Nov 2026 03:25:53 +0000
Message-ID: <594863.patch.de43bbe5fca8@nixpkgs.nixlore.dev>
In-Reply-To: <594863@nixpkgs.nixlore.dev>
References: <594863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594863/commits/de43bbe5fca806394cf3f7a1e3ca2d3c960f1cf8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the team member list is not public? https://github.com/NixOS/nixpkgs/pull/583938#issuecomment-6826114548

(cherry picked from commit 74014c1f9974747ab73c93d82e365adee8d0ca17)
---
 ci/github-script/merge.ts | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/ci/github-script/merge.ts b/ci/github-script/merge.ts
index 7c6a148b2ac6..5b3f1e741c9b 100644
--- a/ci/github-script/merge.ts
+++ b/ci/github-script/merge.ts
@@ -120,12 +120,12 @@ function runChecklist({
       classify(pull_request.base.ref).type.includes('development'),
     'PR touches only files of packages in `pkgs/by-name/`.': allByName,
     'PR is at least one of:': {
-      'Approved by a [committer](https://github.com/orgs/NixOS/teams/nixpkgs-committers).':
+      'Approved by a [committer](https://github.com/NixOS/nixpkgs-committers/tree/main/members).':
         committers.intersection(approvals).size > 0,
       'Backported via label.':
         pull_request.user.login === 'nixpkgs-ci[bot]' &&
         pull_request.head.ref.startsWith('backport-'),
-      'Opened by a [committer](https://github.com/orgs/NixOS/teams/nixpkgs-committers).':
+      'Opened by a [committer](https://github.com/NixOS/nixpkgs-committers/tree/main/members).':
         committers.has(pull_request.user.id),
       'Opened by [@r-ryantm](https://nixos.github.io/nixpkgs-update/r-ryantm/).':
         pull_request.user.login === 'r-ryantm',
