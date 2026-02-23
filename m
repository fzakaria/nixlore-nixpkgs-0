From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm_10: 10.28.0 -> 10.30.0
Date: Mon, 23 Feb 2026 00:29:07 +0000
Message-ID: <488068.c3942003845@nixpkgs.nixlore.dev>
In-Reply-To: <488068@nixpkgs.nixlore.dev>
References: <488068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488068#issuecomment-3942003845
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have done some light investigation and I believe this is the culprit commit: https://github.com/pnpm/pnpm/commit/ba1f5960faa34b0e8f29f2aeeb6145c386594f5c

It seems like electron-builder runs `pnpm list` and applies some logic to decide which packages to bundle:
https://github.com/electron-userland/electron-builder/blob/5d4651dbb29d0730d0fb3be96de79d9348c0a99c/packages/app-builder-lib/src/node-module-collector/pnpmNodeModulesCollector.ts#L13

I believe it doesn't take into account the new `deduped` field in the JSON output.

Found the following related issues:
https://github.com/electron-userland/electron-builder/issues/9603
https://github.com/pnpm/pnpm/issues/10601

It might take a while for a potential fix to propagate to downstream apps. Should we pin those to pnpm 10.29.2 and upgrade pnpm to 10.30.1 everywhere else?
