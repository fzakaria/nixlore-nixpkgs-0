From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/22] doc/rl-2611.section.md: add entry for fetchFromGitea's netrcImpureEnvVars default changes
Date: Sun, 14 Jun 2026 16:08:54 +0000
Message-ID: <531707.patch.7078c2d5a0a9@nixpkgs.nixlore.dev>
In-Reply-To: <531707@nixpkgs.nixlore.dev>
References: <531707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531707/commits/7078c2d5a0a93ec98079060fa6ee798b226ff7c1
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 33cdf427dd32..9181e059467d 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -22,6 +22,25 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `fetchFromGitea`, `fetchFromForgejo`, and `fetchFromCodeberg`'s `netrcImpureEnvVars` for private repository fetching has changed its default from
+  ```nix
+  [
+    "NIX_GITHUB_PRIVATE_USERNAME"
+    "NIX_GITHUB_PRIVATE_PASSWORD"
+  ]
+  ```
+  to
+  ```nix
+  [
+    "NIX_GITEA_PRIVATE_USERNAME"
+    "NIX_GITEA_PRIVATE_PASSWORD"
+  ]
+  ```
+  due to the introduction of the unified fetcher `fetchFromGitProvider` and its argument `providerName`.
+
+  Arguments controlling such default includes `providerName`, `varPrefix`, and `varBase`.
+  See `fetchFromGitProvider` for how they interact with `netrcImpureEnvVars`.
+
 - `moon` has been updated to `2.x` and needs manual migration. See the [migration guide](https://moonrepo.dev/docs/migrate/2.0) for instructions.
 
 - []{#x86_64-darwin-26.11}
