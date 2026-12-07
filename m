From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] linphonePackages.linphone-sdk: 5.5.13 -> 5.5.36
Date: Mon, 07 Dec 2026 09:20:36 +0000
Message-ID: <598670.patch.806127313f97@nixpkgs.nixlore.dev>
In-Reply-To: <598670@nixpkgs.nixlore.dev>
References: <598670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598670/commits/806127313f97c5cb02fdc6cef79796d1ef0455cb
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5f034514b27dda0e870f39b4e658b4297fc680bb)
---
 .../instant-messengers/linphone/default.nix   |  4 +--
 .../mk-linphone-derivation/default.nix        | 26 ++++++-------------
 2 files changed, 10 insertions(+), 20 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/linphone/default.nix b/pkgs/applications/networking/instant-messengers/linphone/default.nix
index 96d1cc091726..43a4fef32893 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/default.nix
+++ b/pkgs/applications/networking/instant-messengers/linphone/default.nix
@@ -8,8 +8,8 @@ makeScopeWithSplicing' {
   extra = self: {
     mkLinphoneDerivation = self.mk-linphone-derivation;
 
-    linphoneSdkVersion = "5.5.13";
-    linphoneSdkHash = "sha256-RsSMLO7wZ7azWF7/KcERkd5et73w0kUZpwsqj9QxZgc=";
+    linphoneSdkVersion = "5.5.36";
+    linphoneSdkHash = "sha256-o1n5kA4SEcNyLTj3IOBEgxCjlQBjV/2yelW61jl4U80=";
   };
   f =
     self:
diff --git a/pkgs/applications/networking/instant-messengers/linphone/mk-linphone-derivation/default.nix b/pkgs/applications/networking/instant-messengers/linphone/mk-linphone-derivation/default.nix
index 81b8e9e05279..f500dd12602a 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/mk-linphone-derivation/default.nix
+++ b/pkgs/applications/networking/instant-messengers/linphone/mk-linphone-derivation/default.nix
@@ -8,29 +8,19 @@
 }:
 let
   # linphone-sdk is hosted on BC's Gitlab instance, however since it imposes
-  # a heavy rate limit / throttling when attempting to fetch submodules, we use their
-  # GitHub mirror instead.
+  # a heavy rate limit / throttling, we use their GitHub mirror instead.
+  #
+  # Note that `linphone-sdk` has many submodules, some of which include
+  # vendored forks of third-party packages. However, we intentionally
+  # do _not_ use them, since those that are forks of third-party projects
+  # _only_ exist on BC's GitLab.
+  #
+  # Instead, we use the upstream packages from nixpkgs instead wherever possible.
   src = fetchFromGitHub {
     owner = "BelledonneCommunications";
     repo = "linphone-sdk";
     tag = linphoneSdkVersion;
     hash = linphoneSdkHash;
-    leaveDotGit = true;
-    postFetch = ''
-      cd $out
-      git remote add origin https://github.com/BelledonneCommunications/linphone-sdk.git
-      git reset --hard HEAD
-      # `external` submodules are hardcoded to resolve to BC's Gitlab instance,
-      # however, since we manually package all required external modules anyway,
-      # we do not need to also fetch them here.
-      #
-      # We also use `--jobs 1` to avoid hitting BC's rate limit for the handful of
-      # hardcoded submodules that we _do_ need.
-      for submodule in $(git config --file .gitmodules --get-regexp path | awk '{print $2}' | grep -v '^external/.*$'); do
-        git submodule update --init --recursive --jobs 1 "$submodule"
-      done
-      find "$out" -name .git -type d -print0 | xargs -0 rm -rf
-    '';
   };
 in
 lib.extendMkDerivation {
