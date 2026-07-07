From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/treefmt: add `gitMinimal` for `treefmt`
Date: Tue, 07 Jul 2026 15:24:22 +0000
Message-ID: <539306.patch.5e76e9dc472a@nixpkgs.nixlore.dev>
In-Reply-To: <539306@nixpkgs.nixlore.dev>
References: <539306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539306/commits/5e76e9dc472ae45dfdfdbfb1c5725dc4d869c881
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

treefmt needs git on the PATH for its default `tree-root` calculation,
`git rev-parse --show-toplevel`

(cherry picked from commit 8d94c496e9f9e0dd95c1f209e3c4cffdbcf7250b)
---
 ci/treefmt.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/ci/treefmt.nix b/ci/treefmt.nix
index 29419056dd77..a0d4ffbc1ef2 100644
--- a/ci/treefmt.nix
+++ b/ci/treefmt.nix
@@ -4,6 +4,11 @@
   ...
 }:
 {
+  runtimeInputs = [
+    # tree-root uses `git rev-parse --show-toplevel`
+    pkgs.gitMinimal
+  ];
+
   settings = {
     # numtide/treefmt-nix defaults
     excludes = [
