From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/github-script/reminders: don't remind on cherry-picks
Date: Sun, 11 Oct 2026 20:49:29 +0000
Message-ID: <572900.rc4243168181@nixpkgs.nixlore.dev>
In-Reply-To: <572900.patch.9e37f67efc89@nixpkgs.nixlore.dev>
References: <572900@nixpkgs.nixlore.dev> <572900.patch.9e37f67efc89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572900#discussion_r4243168181
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/reminders.ts b/ci/github-script/reminders.ts
> @@ -3,6 +3,7 @@ import path from 'node:path'
>  import type * as actionsCore from '@actions/core'
>  import type { context as actionsContext } from '@actions/github'
>  import type { GitHub } from '@actions/github/lib/utils'
> +import { cherryPickedFromSha, shaIsInDevelopmentBranch } from './commits.ts'

This pulls in `bottleneck` (via the `withRateLimit` import in `commits.ts`), leading to [CI failure](https://github.com/NixOS/nixpkgs/actions/runs/38161175864/job/114534381274?pr=572900) because we don't install dependencies when running `reminders.ts`
