From: "TANIGUCHI Kohei" <a.d.xvii.kal.mai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchPnpmDeps,pnpmConfigHook: drop pnpmWorkspace migration guards
Date: Wed, 13 May 2026 14:02:41 +0000
Message-ID: <519799.patch.ea5ff3b2bc60@nixpkgs.nixlore.dev>
In-Reply-To: <519799@nixpkgs.nixlore.dev>
References: <519799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519799/commits/ea5ff3b2bc6078cb3655d0cbbc777ccace57f85c
X-GitHub-Login: cohei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The deprecated singular `pnpmWorkspace` attribute (superseded by
`pnpmWorkspaces` in #350751) has no remaining in-tree users, so the
assert and hook check pointing users to the new attribute are no
longer needed.

Assisted-by: Claude Code (Claude Opus 4.7)
---
 pkgs/build-support/node/fetch-pnpm-deps/default.nix         | 5 -----
 pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh | 5 -----
 2 files changed, 10 deletions(-)

diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
index 35ffb34df4e7..65d7063efac0 100644
--- a/pkgs/build-support/node/fetch-pnpm-deps/default.nix
+++ b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
@@ -59,11 +59,6 @@ in
         else
           pnpm-fixup-state-db;
     in
-    # pnpmWorkspace was deprecated, so throw if it's used.
-    assert
-      !args ? pnpmWorkspace
-      || throw "fetchPnpmDeps: `pnpmWorkspace` is no longer supported, please migrate to `pnpmWorkspaces`.";
-
     assert
       fetcherVersion != null
       || throw "fetchPnpmDeps: `fetcherVersion` is not set, see https://nixos.org/manual/nixpkgs/stable/#javascript-pnpm-fetcherVersion.";
diff --git a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh
index dc732c3822f8..30c8bd444c24 100644
--- a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh
+++ b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh
@@ -74,11 +74,6 @@ pnpmConfigHook() {
     # See: https://pnpm.io/settings#packageimportmethod
     pnpm config set package-import-method clone-or-copy
 
-    if [[ -n "$pnpmWorkspace" ]]; then
-        echo "'pnpmWorkspace' is deprecated, please migrate to 'pnpmWorkspaces'."
-        exit 2
-    fi
-
     echo "Installing dependencies"
     if [[ -n "$pnpmWorkspaces" ]]; then
         local IFS=" "
