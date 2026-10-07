From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ci/github-script:_only_trigger_Maintainers_elig?= =?utf-8?q?ible_to_merge_message_=E2=80=A6?=
Date: Wed, 07 Oct 2026 14:32:07 +0000
Message-ID: <566539.rc4208190598@nixpkgs.nixlore.dev>
In-Reply-To: <566539.r5443868688@nixpkgs.nixlore.dev>
References: <566539@nixpkgs.nixlore.dev> <566539.r5443868688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566539#discussion_r4208190598
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -82,6 +82,10 @@ function runChecklist({
>        noBlockingReviews,
>    }
>  
> +  const mergeableByMaintainer = Object.values(
> +    checklist['PR is at least one of:'],
> +  ).some(Boolean)

I've just realised that checking only the `PR is at least one of` part of the checklist is not actually enough to determine whether a maintainer could merge.

Instead, we need to evaluate the entire checklist, but _before_ the user-specific checklist items are added to it.
