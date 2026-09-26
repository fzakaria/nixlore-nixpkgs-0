From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ci/github-script:_only_trigger_Maintainers_elig?= =?utf-8?q?ible_to_merge_message_=E2=80=A6?=
Date: Sat, 26 Sep 2026 23:27:11 +0000
Message-ID: <566539.rc4113353104@nixpkgs.nixlore.dev>
In-Reply-To: <566539@nixpkgs.nixlore.dev>
References: <566539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566539#discussion_r4113353104
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -355,7 +355,12 @@ export async function handleMerge({
>        '',
>      ]
>  
> -    if (eligible.size > 0 && !eligible.has(comment.user.id)) {
> +    // Display Tip only if this is ready to merge by a maintainer
> +    if (
> +      Object.values(checklist['PR is at least one of:']).some(Boolean) &&

I'm a little uneasy indexing into `checklist` like this, given the key is user-facing text, so a future PR may decide to improve the wording without noticing this usage 300 lines down.

One way to mitigate that would be to define
```js
const isElegibleForMerge = Object.values(checklist['PR is at least one of:']).some(Boolean)
```
further up, immediately after `checklist` is defined. At least that way the definition and usage are together.
