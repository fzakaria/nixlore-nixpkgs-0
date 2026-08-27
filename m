From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_11: 11.22.0 -> 11.25.0
Date: Thu, 27 Aug 2026 23:32:35 +0000
Message-ID: <556837.c5446460062@nixpkgs.nixlore.dev>
In-Reply-To: <556837@nixpkgs.nixlore.dev>
References: <556837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556837#issuecomment-5446460062
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's also broken in 11.23.0 that has this change: 

> A frozen install no longer rewrites the packageManagerDependencies block of pnpm-lock.yaml. When the pnpm version pinned by devEngines.packageManager (or by packageManager) is missing from the lockfile or no longer matches it, --frozen-lockfile now fails with ERR_PNPM_FROZEN_LOCKFILE_WITH_OUTDATED_LOCKFILE instead of resolving the version and saving it, so a manifest whose pin was bumped without regenerating the lockfile can no longer pass CI https://github.com/pnpm/pnpm/issues/14009.

I'm not sure about backporting this now.

Edit: never mind, the error message is not the same.
