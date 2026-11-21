From: "OmerFarukOruc" <OmerFarukOruc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iptvnator: 0.24.0 -> 0.25.0
Date: Sat, 21 Nov 2026 16:15:29 +0000
Message-ID: <586562.c7065507391@nixpkgs.nixlore.dev>
In-Reply-To: <586562@nixpkgs.nixlore.dev>
References: <586562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586562#issuecomment-7065507391
X-GitHub-Login: OmerFarukOruc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built on x86_64-linux only, on the merge commit 6ca0108 (this head merged into 8d2b0d9). I did not start the app.

Two observations:

1. `hosted-backend` in `app.asar` also holds `package.json`, `pnpm-lock.yaml` and `pnpm-workspace.yaml`. `asar list result/share/iptvnator/resources/app.asar | grep -E '^/hosted-backend/[^/]+$'` prints them next to `main.cjs` and `tv-setup`. The `electron-builder.json` of upstream v0.25.0 ships only `main.cjs` and `tv-setup/**/*` there. Is the wider filter intended?
2. The comment above `update-swc-core.patch` says to drop it once 4gray/iptvnator#2182 lands in a release. #2182 was closed on 2026-11-12 without a merge, and upstream master still pins `@swc/core` 1.16.13 (`gh api 'repos/4gray/iptvnator/contents/package.json?ref=master'`). So the drop condition may never be met as written.
