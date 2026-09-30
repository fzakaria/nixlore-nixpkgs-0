From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cdxgen: 13.0.1 -> 13.7.0
Date: Wed, 30 Sep 2026 15:14:13 +0000
Message-ID: <568503.c5914147549@nixpkgs.nixlore.dev>
In-Reply-To: <568503@nixpkgs.nixlore.dev>
References: <568503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568503#issuecomment-5914147549
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried on top of this to use the above `fetcherVersion = 5` pr but on aarch64-darwin the pnpm deps hash was not reproducible, sometimes the network requests will timeout for `optionalDependencies` and `pnpm` is happily allowing that with an exit code 0 and allowing the incomplete tarball cache and this hash is now an incorrect fod hash. Related test in pnpm codebase [`skips_an_optional_dependency_for_every_coded_resolver_failure`](https://github.com/pnpm/pnpm/blob/d2cb36c5a5e911b275f4ce251b59548f07cdae10/pnpm/crates/resolving-deps-resolver/src/resolve_workspace/tests/optional_dependencies.rs#L278).

This doesn't [seem to be](https://github.com/pnpm/pnpm/blob/v11.27.0/pnpm11/installing/deps-resolver/src/resolveDependencies.ts#L2068) [new behavior](https://github.com/pnpm/pnpm/blob/v11.27.0/pnpm11/installing/deps-restorer/src/lockfileToHoistedDepGraph.ts#L290) with pnpm 12 but I never encountered it in pnpm 11. Maybe pnpm 12 has made it more frequent?

Example logs
```
    [WARN] Request took 11618ms: https://registry.npmjs.org/typescript
    [WARN] GET https://registry.npmjs.org/@cdxgen/cdxgen-plugins-bin-linux-arm/-/cdxgen-plugins-bin-linux-arm-4.0.0.tgz error (Failed to fetch
  https://registry.npmjs.org/@cdxgen/cdxgen-plugins-bin-linux-arm/-/cdxgen-plugins-bin-linux-arm-4.0.0.tgz: error decoding response body:
  request or response body error: operation timed out) — 1
    [WARN] GET https://registry.npmjs.org/@appthreat/atom-linux-arm64-musl/-/atom-linux-arm64-musl-3.1.1.tgz error (Failed to fetch
  https://registry.npmjs.org/@appthreat/atom-linux-arm64-musl/-/atom-linux-arm64-musl-3.1.1.tgz: error decoding response body: request or
  response body error: operation timed out) — 1
    [WARN] GET https://registry.npmjs.org/@appthreat/atom-linux-amd64-musl/-/atom-linux-amd64-musl-3.1.1.tgz error (Failed to fetch
  https://registry.npmjs.org/@appthreat/atom-linux-amd64-musl/-/atom-linux-amd64-musl-3.1.1.tgz: error decoding response body: request or
  response body error: operation timed out) — 1
    [WARN] 1 other warnings
    [WARN] 2 other warnings
    ...
    [WARN] 27 other warnings
    optionalDependencies:
    + @cdxgen/cdxgen-plugins-bin 4.0.0
    + @cdxgen/cdxgen-plugins-bin-darwin-amd64 4.0.0

```
I work around it with this for cdxgen derivation, but I am not sure whether some sort of fix should be in the `fetchPnpmDeps` call itself? e.g. running `pnpm config set fetch-retries 5; pnpm config set fetch-timeout 600000`.
```patch
diff --git a/pkgs/by-name/cd/cdxgen/package.nix b/pkgs/by-name/cd/cdxgen/package.nix
index efa4c70247d2..021a28ec6df5 100644
--- a/pkgs/by-name/cd/cdxgen/package.nix
+++ b/pkgs/by-name/cd/cdxgen/package.nix
@@ -35,8 +35,15 @@ stdenv.mkDerivation (finalAttrs: {
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_12;
-    fetcherVersion = 4;
-    hash = "sha256-xgxO0AgtAKyVIpqaEDtaYK0Tzx+JD+rZvTXLcLyg94I=";
+    fetcherVersion = 5;
+    hash = "sha256-WMMGDxugG6j/z5aTgjG8IOBivbXCfZjYjgJHAQS/Ke0=";
+    # cdxgen has ~1.5GB of optional dependencies. pnpm silently ignores
+    # network timeouts for optional dependencies, leading to non-deterministic
+    # hashes. Increasing the timeouts prevents them from being silently dropped.
+    prePnpmInstall = ''
+      pnpm config set fetch-retries 5
+      pnpm config set fetch-timeout 600000
+    '';
   };
 
   installPhase = ''
```
