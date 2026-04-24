From: "Bastian Asmussen" <bastian@asmussen.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fetchFromForgejo: init
Date: Fri, 24 Apr 2026 12:53:26 +0000
Message-ID: <513072.patch.74cda751124c@nixpkgs.nixlore.dev>
In-Reply-To: <513072@nixpkgs.nixlore.dev>
References: <513072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513072/commits/74cda751124c9accb78740aba1644f66c67f419c
X-GitHub-Login: BastianAsmussen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchforgejo/default.nix | 130 ++++++++++++++++++++
 pkgs/build-support/fetchforgejo/tests.nix   |  37 ++++++
 pkgs/test/default.nix                       |   1 +
 pkgs/top-level/all-packages.nix             |   2 +-
 4 files changed, 169 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/build-support/fetchforgejo/default.nix
 create mode 100644 pkgs/build-support/fetchforgejo/tests.nix

diff --git a/pkgs/build-support/fetchforgejo/default.nix b/pkgs/build-support/fetchforgejo/default.nix
new file mode 100644
index 000000000000..d436fb3d0d5b
--- /dev/null
+++ b/pkgs/build-support/fetchforgejo/default.nix
@@ -0,0 +1,130 @@
+{
+  lib,
+  repoRevToNameMaybe,
+  fetchgit,
+  fetchzip,
+}:
+lib.makeOverridable (
+  {
+    owner,
+    repo,
+    rev ? null,
+    tag ? null,
+    name ? repoRevToNameMaybe repo (lib.revOrTag rev tag) "forgejo",
+    domain,
+    fetchSubmodules ? false,
+    leaveDotGit ? false,
+    deepClone ? false,
+    forceFetchGit ? false,
+    sparseCheckout ? [ ],
+    private ? false,
+    varPrefix ? null,
+    meta ? { },
+    ...
+  }@args:
+  assert (
+    lib.assertMsg (lib.xor (tag == null) (
+      rev == null
+    )) "fetchFromForgejo requires one of either `rev` or `tag` to be provided (not both)."
+  );
+  let
+    revOrTag = if tag != null then tag else rev;
+    baseUrl = "https://${domain}/${owner}/${repo}";
+    gitRepoUrl = "${baseUrl}.git";
+
+    useFetchGit =
+      fetchSubmodules || leaveDotGit || deepClone || forceFetchGit || (sparseCheckout != [ ]);
+
+    fetcher = if useFetchGit then fetchgit else fetchzip;
+
+    varBase = "NIX${lib.optionalString (varPrefix != null) "_${varPrefix}"}_FORGEJO_PRIVATE_";
+
+    privateAttrs = lib.optionalAttrs private {
+      netrcPhase = ''
+        if [ -z "''$${varBase}TOKEN" ]; then
+          echo "Error: Private fetchFromForgejo requires the nix building process (nix-daemon in multi user mode) to have the ${varBase}TOKEN env var set." >&2
+          exit 1
+        fi
+      ''
+      + ''
+        cat > netrc <<EOF
+        machine ${domain}
+                login token
+                password ''$${varBase}TOKEN
+        EOF
+      '';
+      netrcImpureEnvVars = [ "${varBase}TOKEN" ];
+    };
+
+    passthruAttrs = removeAttrs args [
+      "owner"
+      "repo"
+      "rev"
+      "tag"
+      "domain"
+      "fetchSubmodules"
+      "forceFetchGit"
+      "private"
+      "varPrefix"
+      "leaveDotGit"
+      "deepClone"
+      "meta"
+    ];
+
+    position =
+      if args.meta.description or null != null then
+        builtins.unsafeGetAttrPos "description" args.meta
+      else if tag != null then
+        builtins.unsafeGetAttrPos "tag" args
+      else
+        builtins.unsafeGetAttrPos "rev" args;
+
+    newMeta =
+      meta
+      // {
+        homepage = meta.homepage or baseUrl;
+      }
+      // lib.optionalAttrs (position != null) {
+        position = "${position.file}:${toString position.line}";
+      };
+
+    fetcherArgs =
+      (
+        if useFetchGit then
+          {
+            url = gitRepoUrl;
+            inherit
+              rev
+              tag
+              deepClone
+              fetchSubmodules
+              sparseCheckout
+              leaveDotGit
+              ;
+          }
+        else
+          {
+            url =
+              if private then
+                "https://${domain}/api/v1/repos/${owner}/${repo}/archive/${revOrTag}.tar.gz"
+              else
+                "${baseUrl}/archive/${revOrTag}.tar.gz";
+            extension = "tar.gz";
+            passthru = {
+              inherit gitRepoUrl;
+            };
+          }
+      )
+      // privateAttrs
+      // passthruAttrs
+      // {
+        inherit name;
+      };
+  in
+  fetcher fetcherArgs
+  // {
+    meta = newMeta;
+    inherit owner repo tag;
+    rev = revOrTag;
+  }
+)
diff --git a/pkgs/build-support/fetchforgejo/tests.nix b/pkgs/build-support/fetchforgejo/tests.nix
new file mode 100644
index 000000000000..d6bbd9db0477
--- /dev/null
+++ b/pkgs/build-support/fetchforgejo/tests.nix
@@ -0,0 +1,37 @@
+{
+  testers,
+  fetchFromForgejo,
+  ...
+}:
+{
+  # Simple tag-based archive fetch.
+  simple-tag = testers.invalidateFetcherByDrvHash fetchFromForgejo {
+    name = "zig-source";
+    domain = "codeberg.org";
+    owner = "ziglang";
+    repo = "zig";
+    tag = "0.14.0";
+    hash = "sha256-VyteIp5ZRt6qNcZR68KmM7CvN2GYf8vj5hP+gHLkuVk=";
+  };
+
+  # Rev-based archive fetch (0.16.0, the first release made natively on Codeberg).
+  simple-rev = testers.invalidateFetcherByDrvHash fetchFromForgejo {
+    name = "zig-0.16.0-source";
+    domain = "codeberg.org";
+    owner = "ziglang";
+    repo = "zig";
+    rev = "44d9672fed001115e674fd5ddb32747ef43a7af4";
+    hash = "sha256-2sTMhaasyrKoBnyH/hQrNCbi0Vh6HekIrpE4XkyQulQ=";
+  };
+
+  # Git-based fetch (exercises the fetchgit path).
+  fetch-git = testers.invalidateFetcherByDrvHash fetchFromForgejo {
+    name = "zig-git-source";
+    domain = "codeberg.org";
+    owner = "ziglang";
+    repo = "zig";
+    tag = "0.14.0";
+    forceFetchGit = true;
+    hash = "sha256-VyteIp5ZRt6qNcZR68KmM7CvN2GYf8vj5hP+gHLkuVk=";
+  };
+}
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index 927078483580..bb9ec148e245 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -152,6 +152,7 @@ in
     callPackages ../build-support/fetchnextcloudapp/tests.nix { }
   );
   fetchFromBitbucket = recurseIntoAttrs (callPackages ../build-support/fetchbitbucket/tests.nix { });
+  fetchFromForgejo = recurseIntoAttrs (callPackages ../build-support/fetchforgejo/tests.nix { });
   fetchFromGitHub = recurseIntoAttrs (callPackages ../build-support/fetchgithub/tests.nix { });
   fetchFirefoxAddon = recurseIntoAttrs (
     callPackages ../build-support/fetchfirefoxaddon/tests.nix { }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3a35959a029a..fb9986dabdad 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -708,7 +708,7 @@ with pkgs;
 
   fetchFromGitea = callPackage ../build-support/fetchgitea { };
 
-  fetchFromForgejo = fetchFromGitea;
+  fetchFromForgejo = callPackage ../build-support/fetchforgejo { };
 
   fetchFromCodeberg = callPackage ../build-support/fetchcodeberg { };
 
