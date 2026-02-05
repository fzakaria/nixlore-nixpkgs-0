From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] fetchPnpmDeps: Use lib.assertMsg
Date: Thu, 05 Feb 2026 22:16:37 +0000
Message-ID: <487443.patch.868132fafd47@nixpkgs.nixlore.dev>
In-Reply-To: <487443@nixpkgs.nixlore.dev>
References: <487443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487443/commits/868132fafd477c795ecb636382aee0ac45de8188
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node/fetch-pnpm-deps/pnpm-fetch-deps.nix     | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-fetch-deps.nix b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-fetch-deps.nix
index 597709ad97f9..5e145e654b29 100644
--- a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-fetch-deps.nix
+++ b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-fetch-deps.nix
@@ -52,17 +52,15 @@ lib.extendMkDerivation {
       filterFlags = lib.map (package: "--filter=${package}") pnpmWorkspaces;
     in
     # pnpmWorkspace was deprecated, so throw if it's used.
-    assert (lib.throwIf (args ? pnpmWorkspace)
-      "fetchPnpmDeps: `pnpmWorkspace` is no longer supported, please migrate to `pnpmWorkspaces`."
-    ) true;
+    assert lib.assertMsg (
+      !args ? pnpmWorkspace
+    ) "fetchPnpmDeps: `pnpmWorkspace` is no longer supported, please migrate to `pnpmWorkspaces`.";
 
-    assert (lib.throwIf (fetcherVersion == null)
-      "fetchPnpmDeps: `fetcherVersion` is not set, see https://nixos.org/manual/nixpkgs/stable/#javascript-pnpm-fetcherVersion."
-    ) true;
+    assert lib.assertMsg (fetcherVersion != null)
+      "fetchPnpmDeps: `fetcherVersion` is not set, see https://nixos.org/manual/nixpkgs/stable/#javascript-pnpm-fetcherVersion.";
 
-    assert (lib.throwIf (!(builtins.elem fetcherVersion supportedFetcherVersions))
-      "fetchPnpmDeps `fetcherVersion` is not set to a supported value (${lib.concatStringsSep ", " (map toString supportedFetcherVersions)}), see https://nixos.org/manual/nixpkgs/stable/#javascript-pnpm-fetcherVersion."
-    ) true;
+    assert lib.assertMsg (builtins.elem fetcherVersion supportedFetcherVersions)
+      "fetchPnpmDeps `fetcherVersion` is not set to a supported value (${lib.concatStringsSep ", " (map toString supportedFetcherVersions)}), see https://nixos.org/manual/nixpkgs/stable/#javascript-pnpm-fetcherVersion.";
     {
       name = "${pname}-pnpm-deps";
 
