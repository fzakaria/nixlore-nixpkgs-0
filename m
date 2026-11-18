From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm_*: various updates
Date: Wed, 18 Nov 2026 22:10:48 +0000
Message-ID: <569968.c6993100131@nixpkgs.nixlore.dev>
In-Reply-To: <569968@nixpkgs.nixlore.dev>
References: <569968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569968#issuecomment-6993100131
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to build `immich.pnpmDeps`, but some pnpm 11 version (and probably pnpm 12 too) added a new `gypfile` field to some packages

See diff here:
```diff
 Mapping sha512-++QEw4DIY7WGoukz+/+A/8dGYPT9l9yIadnmSgZ8Rjr3YVSVDipQSO9CdnJo9ePqFqUUqh+wk9uIaoiAwsiPkA==	get-tsconfig@4.14.3...
 {
   requiresBuild: false,
@@ -44025,10 +43936,11 @@
     devDependencies: {
       'prebuildify-platform-packages': '5.0.4',
       'prebuildify-ci': '^1.0.5',
       'prebuildify-cross': '5.0.0'
     },
+    gypfile: true,
     name: 'msgpackr-extract',
     optionalDependencies: {
       '@msgpackr-extract/msgpackr-extract-darwin-arm64': '3.0.4',
       '@msgpackr-extract/msgpackr-extract-darwin-x64': '3.0.4',
       '@msgpackr-extract/msgpackr-extract-linux-arm': '3.0.4',
@@ -49619,10 +49531,11 @@
       path: '^0.12.7',
       'pre-commit': '^1.2.2',
       'safe-buffer': '^5.1.1'
     },
     directories: {},
+    gypfile: false,
     name: 'node-addon-api'
   },
   algo: 'sha512',
   files: Map(19) {
     'nothing.c' => {
@@ -57214,10 +57127,11 @@
       path: '^0.12.7',
       'pre-commit': '^1.2.2',
       'safe-buffer': '^5.1.1'
     },
     directories: {},
+    gypfile: false,
     name: 'node-addon-api'
   },
   algo: 'sha512',
   files: Map(18) {
     'nothing.c' => {
@@ -204694,10 +204608,11 @@
       'pre-commit': '^1.2.2',
       semver: '^7.6.0'
     },
     directories: {},
     engines: { node: '^18 || ^20 || >= 21' },
+    gypfile: false,
     name: 'node-addon-api'
   },
   algo: 'sha512',
   files: Map(18) {
     'nothing.c' => {
@@ -369375,6 +369290,6 @@
       mode: 420,
       size: 3166
     }
   }
 }
```

I'll take a look tomorrow
