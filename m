From: "mulatta" <mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vikunja-desktop: pnpm_10_29_2 -> pnpm_10
Date: Thu, 02 Jul 2026 09:57:46 +0000
Message-ID: <537731.c4864471031@nixpkgs.nixlore.dev>
In-Reply-To: <537731@nixpkgs.nixlore.dev>
References: <537731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537731#issuecomment-4864471031
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a runtime packaging issue after switching this package to `pnpm_10`.

With `pnpm_10` and the upstream v2.3.0 lockfile, `vikunja-desktop` starts but crashes with:

 ```
 Error: Cannot find module 'ee-first'
 Require stack:
 - .../app.asar/node_modules/on-finished/index.js
 - .../app.asar/node_modules/finalhandler/index.js
 - .../app.asar/node_modules/express/lib/application.js
 ```

This is the known pnpm/electron-builder compatibility issue: pnpm 10.29.3 changed `pnpm ls --json`, and older electron-builder versions can omit transitive runtime dependencies from `app.asar`.

Vikunja v2.3.0 pins `electron-builder 26.8.1`; upstream `main` already uses `electron-builder 26.15.3`. I amended the package to apply a local patch generated from the v2.3.0 desktop lockfile with `pnpm_10`, using `electron-builder 26.15.3` to match upstream main.
