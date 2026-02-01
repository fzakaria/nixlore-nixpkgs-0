From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] ci/github-script/merge: add defaults for optional parameters
Date: Sun, 01 Feb 2026 05:29:44 +0000
Message-ID: <485846.patch.780cce2b0de1@nixpkgs.nixlore.dev>
In-Reply-To: <485846@nixpkgs.nixlore.dev>
References: <485846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485846/commits/780cce2b0de1abf07a014299137c8100ffa45018
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The runChecklist function is intentionally called without user and
userIsMaintainer when checking label eligibility (vs actual merging).
Add default values to make this explicit. Found by TypeScript.
---
 ci/github-script/merge.js | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
index 964201bc3d9e..57838fccc979 100644
--- a/ci/github-script/merge.js
+++ b/ci/github-script/merge.js
@@ -7,8 +7,8 @@ function runChecklist({
   pull_request,
   log,
   maintainers,
-  user,
-  userIsMaintainer,
+  user = null,
+  userIsMaintainer = false,
 }) {
   const allByName = files.every(
     ({ filename }) =>
