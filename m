From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/labels: fix unmaintained packages
Date: Sat, 01 Nov 2025 10:56:06 +0000
Message-ID: <457516.patch.1e1fe53f87ce@nixpkgs.nixlore.dev>
In-Reply-To: <457516@nixpkgs.nixlore.dev>
References: <457516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457516/commits/1e1fe53f87ce317c0193fde8164ffe3844dd9306
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The labeler currently breaks for unmaintained packages after the recent
change to use maintainer maps.

(cherry picked from commit 7b4a437e9920b1ff522f5039281f7cefcd466640)
---
 ci/github-script/labels.js | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/ci/github-script/labels.js b/ci/github-script/labels.js
index a435e6e68bf5..adb730aa257d 100644
--- a/ci/github-script/labels.js
+++ b/ci/github-script/labels.js
@@ -299,10 +299,10 @@ module.exports = async ({ github, context, core, dry }) => {
         '11.by: package-maintainer':
           packages.length &&
           packages.every((pkg) =>
-            maintainers[pkg].includes(pull_request.user.id),
+            maintainers[pkg]?.includes(pull_request.user.id),
           ),
         '12.approved-by: package-maintainer': packages.some((pkg) =>
-          maintainers[pkg].some((m) => approvals.has(m)),
+          maintainers[pkg]?.some((m) => approvals.has(m)),
         ),
       })
     }
