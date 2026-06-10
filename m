From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pnpmFetchDeps: print an informational message during build that new fetcherVersion exists
Date: Wed, 10 Jun 2026 08:46:48 +0000
Message-ID: <529335.c4668284154@nixpkgs.nixlore.dev>
In-Reply-To: <529335@nixpkgs.nixlore.dev>
References: <529335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529335#issuecomment-4668284154
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that migrating `fetcherVersion = 3` to `fetcherVersion = 4` only affects `pnpm_11` packages, so other than being on the latest version it has no benefits for `pnpm_10` and older (it will cause a rebuilt and a hash change, since the FOD stores the `fetcherVersion`).

I'm fine with advertising the latest `fetcherVersion` during build even regardless if it has a functional difference for the current pnpm version (we could put it somewhere that doesn't print a lot of messages for more visibility). For now I think an eval warning would be overkill for everything, but it could be added for `pnpm_11` packages.
