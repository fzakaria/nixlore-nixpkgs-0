From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests.fetchRepoProject: init
Date: Mon, 07 Sep 2026 17:31:23 +0000
Message-ID: <560963.patch.a1fd1fc75c73@nixpkgs.nixlore.dev>
In-Reply-To: <560963@nixpkgs.nixlore.dev>
References: <560963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560963/commits/a1fd1fc75c7378c6a5fbcc1bc979e3eba02d74bf
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/build-support/fetchrepoproject/tests.nix | 33 +++++++++++++++++++
 pkgs/test/default.nix                         |  1 +
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/build-support/fetchrepoproject/tests.nix

diff --git a/pkgs/build-support/fetchrepoproject/tests.nix b/pkgs/build-support/fetchrepoproject/tests.nix
new file mode 100644
index 000000000000..339be98cc859
--- /dev/null
+++ b/pkgs/build-support/fetchrepoproject/tests.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  testers,
+  fetchRepoProject,
+  ...
+}:
+
+{
+  # fetch repo by git rev
+  manifest-demo-by-rev = testers.invalidateFetcherByDrvHash fetchRepoProject {
+    name = "manifest-demo-git-repo-by-rev";
+    manifest = "https://github.com/iayanpahwa/manifest-demo.git";
+    rev = "6f731a3dd689d58333e53e259cd3b7d2242a4dc8";
+    hash = "sha256-cMEvM9lqi8Zl/cFLnTHYv/VVxTzBTHkvhs+jp5U7M/g=";
+  };
+
+  # fetch repo by tag
+  sel4test-by-tag = testers.invalidateFetcherByDrvHash fetchRepoProject {
+    name = "sel4test-by-tag";
+    manifest = "https://github.com/seL4/sel4test-manifest.git";
+    rev = "refs/tags/16.0.0";
+    hash = "sha256-W2vOPWpbcgYPdo+Ife2ddFi3Xpe5Q9jjYqUJd31NQBA=";
+  };
+
+  # use different manifest in repo
+  sel4test-manifestName = testers.invalidateFetcherByDrvHash fetchRepoProject {
+    name = "sel4refos-manifestName";
+    manifest = "https://github.com/seL4/refos-manifest.git";
+    rev = "ccb3225268ec9802a7a23b1d3e1b193067484741";
+    manifestName = "working.xml";
+    hash = "sha256-p/pqSkmWMtTXFg5ABgGcScXczF2rzuL1Vz4/v14OrZs=";
+  };
+}
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index d872ec067a7c..b44d86db0dc8 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -148,6 +148,7 @@ in
   fetchDebianPatch = recurseIntoAttrs (callPackages ../build-support/fetchdebianpatch/tests.nix { });
   fetchzip = recurseIntoAttrs (callPackages ../build-support/fetchzip/tests.nix { });
   fetchgit = recurseIntoAttrs (callPackages ../build-support/fetchgit/tests.nix { });
+  fetchRepoProject = recurseIntoAttrs (callPackages ../build-support/fetchrepoproject/tests.nix { });
   fetchNextcloudApp = recurseIntoAttrs (
     callPackages ../build-support/fetchnextcloudapp/tests.nix { }
   );
