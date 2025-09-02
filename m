From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 1.138.1 -> 1.140.1
Date: Tue, 02 Sep 2025 14:24:44 +0000
Message-ID: <437776.c3245585285@nixpkgs.nixlore.dev>
In-Reply-To: <437776@nixpkgs.nixlore.dev>
References: <437776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437776#issuecomment-3245585285
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I tried looking into the nixos test failure and found a way to make it work: [0001-immich-build-correctly-with-pnpm.patch](https://github.com/user-attachments/files/22096018/0001-immich-build-correctly-with-pnpm.patch)

The issues was that simply `mv`-ing node_modules into `$out` didn't work (and caused a ton of broken symlinks due to stuff simply not being there), which is why i switched to using `pnpm deploy`, which upstream uses for building their docker image. I also added back dependencies to build sharp again, which was not being built due to the pnpm config hook using `--ignore-scripts`. (technically sharp is built during the install phase now since it's "batched" with pnpm deploy, but after a lot of trying I couldn't find a way to make it build in the buildPhase).

Additionally, the update script is now broken since immich switched to a repo-wide pnpm lockfile (instead of per-workspace npm lockfiles), which can probably easily be changed, but I don't know & haven't found a way to get the hash for pnpmDeps like you can with prefetch-npm-deps.

Finally, I haven't gotten around to fixing the broken symlinks in immich-cli, which appeared to be working fine in my limited testing. I think it would be a good idea to look into "splitting" pnpm deps (probably with `pnpmWorkspaces` in fetchDeps) instead of copying everything somewhat bluntly, as I believe it could reduce reduce the closure size for immich-cli.

Also, here's the diff for sources.json to update to 1.40.1:
```diff
diff --git a/pkgs/by-name/im/immich/sources.json b/pkgs/by-name/im/immich/sources.json
index e5828b64b0e0..37f92b1533cf 100644
--- a/pkgs/by-name/im/immich/sources.json
+++ b/pkgs/by-name/im/immich/sources.json
@@ -1,10 +1,10 @@
 {
-  "version": "1.139.4",
-  "hash": "sha256-xPrEWKbvC9o/093+PVqchZDehnZUQLVxsFhmdBzGrW0=",
+  "version": "1.140.1",
+  "hash": "sha256-Bo9wFP0u39aoaNjc8K4Im3HRGZR/TLrDB7+UDAhV1xA=",
   "pnpmDepsHash": "sha256-DIcUKuU+ToRh/kSLcs4ZEHy7zhFir2nlbRx+/kMagrA=",
   "components": {
     "cli": {
-      "version": "2.2.84"
+      "version": "2.2.86"
     },
     "geonames": {
       "timestamp": "20250818205425",
```
