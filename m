From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pnpm_11: init at 11.1.0
Date: Wed, 20 May 2026 09:46:05 +0000
Message-ID: <505103.c4496933583@nixpkgs.nixlore.dev>
In-Reply-To: <505103@nixpkgs.nixlore.dev>
References: <505103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505103#issuecomment-4496933583
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Derivations that use `fetchPnpmDeps` without pinning the `pnpm` version can fail with the error `ERR_PNPM_LOCKFILE_CONFIG_MISMATCH`. The error can be fixed by pinning to the older version of pnpm in the build derivation as documented [here](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/javascript.section.md#pnpm-javascript-pnpm).

Might be something to add to the pnpmConfigHook error handling in future.
