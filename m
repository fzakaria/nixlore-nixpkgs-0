From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpmConfigHook,fetchPnpmDeps: use append-only reporter
Date: Sat, 22 Aug 2026 21:30:32 +0000
Message-ID: <554756.r5001092774@nixpkgs.nixlore.dev>
In-Reply-To: <554756@nixpkgs.nixlore.dev>
References: <554756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554756#pullrequestreview-5001092774
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

That's an even cleaner solution to the logging problem (https://github.com/NixOS/nixpkgs/issues/550764), thanks a lot!

- Diff LGTM
- The `reporter` setting is not very well documented (except for `pnpm install`), but it looks like it's part of the [official `pnpm-workspace.yaml` schema](https://github.com/SchemaStore/schemastore/blob/c3495d15ce1fce530d4e0b698c065f57451f4924/src/schemas/json/pnpm-workspace.json#L656-L660) and running `pnpm config set reporter append-only` does seem to have an effect for both pnpm 10 and 11, so this should be fine.
- Verified that the logs are now printed cleanly when building `svelte-check` (both with and without using `pnpmBuildHook`) as well as when building `svelte-check.pnpmDeps` (all scenarios tested with both `pnpm_10` and `pnpm_11`)

Reviewed-by: thunze <thunze@users.noreply.github.com>
