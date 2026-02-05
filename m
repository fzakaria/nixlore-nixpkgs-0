From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] fetchPnpmDeps: Use strictDeps and structuredAttrs
Date: Thu, 05 Feb 2026 22:16:38 +0000
Message-ID: <487443.patch.363ae7adb687@nixpkgs.nixlore.dev>
In-Reply-To: <487443@nixpkgs.nixlore.dev>
References: <487443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487443/commits/363ae7adb6878c751be59eb64aca1e96825d61f7
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/node/fetch-pnpm-deps/pnpm-fetch-deps.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-fetch-deps.nix b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-fetch-deps.nix
index 5e145e654b29..d62647e090d2 100644
--- a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-fetch-deps.nix
+++ b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-fetch-deps.nix
@@ -63,6 +63,8 @@ lib.extendMkDerivation {
       "fetchPnpmDeps `fetcherVersion` is not set to a supported value (${lib.concatStringsSep ", " (map toString supportedFetcherVersions)}), see https://nixos.org/manual/nixpkgs/stable/#javascript-pnpm-fetcherVersion.";
     {
       name = "${pname}-pnpm-deps";
+      strictDeps = true;
+      __structuredAttrs = true;
 
       nativeBuildInputs = [
         cacert
