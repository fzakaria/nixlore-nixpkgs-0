From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/treefmt: add `gitMinimal` for `treefmt`
Date: Tue, 07 Jul 2026 08:18:37 +0000
Message-ID: <539198.patch.8d94c496e9f9@nixpkgs.nixlore.dev>
In-Reply-To: <539198@nixpkgs.nixlore.dev>
References: <539198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539198/commits/8d94c496e9f9e0dd95c1f209e3c4cffdbcf7250b
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

treefmt needs git on the PATH for its default `tree-root` calculation,
`git rev-parse --show-toplevel`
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
