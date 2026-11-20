From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm_*: various updates
Date: Fri, 20 Nov 2026 21:35:57 +0000
Message-ID: <569968.c7051192960@nixpkgs.nixlore.dev>
In-Reply-To: <569968@nixpkgs.nixlore.dev>
References: <569968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569968#issuecomment-7051192960
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welp. This is unfixable. This is the diff of the data that pnpm-fixup-state-db patched for vencord.pnpmDeps. As you can see, the entry for https://codeload.github.com/mattdesl/gifenc/tar.gz/64842fca317b112a8590f8fef2bf3825da8f6fe3 suddenly lost the entry for its .gitignore file. Probably some effort to make it slimmer or whatever. This is borderline impossible to fix on our side. Which means we have to introduce different version of pnpm_12, just like we had to with pnpm_10. *sigh*

```diff
+Done in 10.4s using pnpm v12.22.0
 Running phase: fixupPhase
 @nix { "action": "setPhase", "phase": "fixupPhase" }
 Mapping https://codeload.github.com/mattdesl/gifenc/tar.gz/64842fca317b112a8590f8fef2bf3825da8f6fe3	not-built...
 {
   algo: 'sha512',
   requiresBuild: false,
   requiresPrepare: false,
-  files: Map(17) {
-    '.gitignore' => {
-      digest: '2f31a105e61f23b5a43603befd4d09f413fb8b8253c44266e0a6cc907edb938489a9eb430f2855d0dbeadff396b147caf0073d79117604b0fcbf7ae9d636a73d',
-      mode: 420,
-      size: 57,
-      checkedAt: 0
-    },
+  files: Map(16) {
     'LICENSE.md' => {
       digest: 'a6e72bf060a467a54f0ed95e9f075abf8fb0402a325a785136691e532fd77ddf95e5fba95c38bdbf5ae8c5e8735bfa87c7d2c88a047def0f548db50161348906',
       mode: 420,
       size: 1083,
       checkedAt: 0
```
