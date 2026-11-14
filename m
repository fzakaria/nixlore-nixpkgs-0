From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] ci/treefmt: ignore pnpm-lock.yaml
Date: Sat, 14 Nov 2026 11:34:35 +0000
Message-ID: <588094.patch.e440b89b074d@nixpkgs.nixlore.dev>
In-Reply-To: <588094@nixpkgs.nixlore.dev>
References: <588094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588094/commits/e440b89b074dbfb0073d7752302569fa5af58a3c
X-GitHub-Login: Klipar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In-tree pnpm-lock.yaml files should not be formatted, as they will not
follow style once updated.

Co-authored-by: Matt Sturgeon <matt@sturgeon.me.uk>
Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit a579e45ded7f488b85cdc4edd091082605078c63)
---
 ci/treefmt.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/ci/treefmt.nix b/ci/treefmt.nix
index 4a62db801333..57fa0703dec7 100644
--- a/ci/treefmt.nix
+++ b/ci/treefmt.nix
@@ -10,12 +10,13 @@
   ];
 
   settings = {
-    # numtide/treefmt-nix defaults
+    # Based on numtide/treefmt-nix defaults
     excludes = [
       "*.lock"
       "*.patch"
       "*.diff"
       "package-lock.json"
+      "pnpm-lock.yaml"
       "go.mod"
       "go.sum"
       ".gitattributes"
