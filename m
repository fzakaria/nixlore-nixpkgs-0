From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "karakeep: fix worker crash by switching to nodejs_22"
Date: Tue, 03 Nov 2026 05:16:37 +0000
Message-ID: <582444.r5747549810@nixpkgs.nixlore.dev>
In-Reply-To: <582444@nixpkgs.nixlore.dev>
References: <582444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582444#pullrequestreview-5747549810
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds and runs fine, karakeep-workers quiet, not spewing errors as in the original issue. Archiving bits work as normal.

```
Nov 02 21:08:40 makoto start-workers[1193]: 2026-11-03T05:08:40.305Z info: Starting backup worker ...
Nov 02 21:08:40 makoto start-workers[1193]: 2026-11-03T05:08:40.306Z info: [crawler] Loading adblocker ...
Nov 02 21:08:40 makoto start-workers[1193]: 2026-11-03T05:08:40.306Z info: Starting video worker ...
Nov 02 21:08:40 makoto start-workers[1193]: 2026-11-03T05:08:40.311Z info: Listening on http://127.0.0.1:40887
Nov 02 21:08:44 makoto start-workers[1193]: 2026-11-03T05:08:44.062Z info: [crawler] Loaded autoconsent CMP opt-out rules.
Nov 02 21:08:44 makoto start-workers[1193]: 2026-11-03T05:08:44.063Z info: Running in browserless mode
Nov 02 21:08:44 makoto start-workers[1193]: 2026-11-03T05:08:44.064Z info: [Crawler] Not defined in the server configuration BROWSER_COOKI>
Nov 02 21:08:44 makoto start-workers[1193]: 2026-11-03T05:08:44.064Z info: Starting crawler worker ...
Nov 02 21:08:44 makoto start-workers[1193]: 2026-11-03T05:08:44.064Z info: Starting crawler worker ...
Nov 02 21:08:44 makoto start-workers[1193]: 2026-11-03T05:08:44.072Z info: [import] Starting import polling worker
```

Can also confirm the machine running my instance did this:

```
Version changes:
...
[C.]  #3  nodejs       22.23.4, 24.22.1, 24.22.1-source -> 24.21.0, 24.22.1, 24.22.1-source
[C.]  #4  nodejs-slim  22.23.4, 22.23.4-corepack, 22.23.4-npm, 24.22.1, 24.22.1-corepack, 24.22.1-npm -> 24.21.0, 24.21.0-corepack, 24.21.0-npm, 24.22.1, 24.22.1-corepack, 24.22.1-npm
```

One less box running v22. LGTM.
