From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ci/github-script:_only_trigger_Maintainers_elig?= =?utf-8?q?ible_to_merge_message_=E2=80=A6?=
Date: Wed, 07 Oct 2026 14:30:55 +0000
Message-ID: <566539.rc4208177585@nixpkgs.nixlore.dev>
In-Reply-To: <566539.patch.a3edf85590eb@nixpkgs.nixlore.dev>
References: <566539@nixpkgs.nixlore.dev> <566539.patch.a3edf85590eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566539#discussion_r4208177585
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.ts b/ci/github-script/merge.ts
> @@ -355,13 +359,14 @@ export async function handleMerge({
> [...]
>        const users = await Promise.all(
>          Array.from(eligible, async (id) => (await getUser(id)).login),
>        )
>        body.push(
>          '> [!TIP]',
> -        '> Maintainers eligible to merge are:',
> +        `> Maintainers ${mergeableByMaintainer ? 'eligible to merge' : 'of all touched packages'} are:`,
>          ...users.map((login) => `> - ${login}`),

`mergeableByMaintainer` is not actually in scope here, it needs to be returned from `runChecklist`
