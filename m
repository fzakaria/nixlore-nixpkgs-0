From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/{review,reviewed}: hand off review metadata via artifact
Date: Sat, 13 Jun 2026 06:22:16 +0000
Message-ID: <520522.rc3407537813@nixpkgs.nixlore.dev>
In-Reply-To: <520522.patch.0589ad0939bf@nixpkgs.nixlore.dev>
References: <520522@nixpkgs.nixlore.dev> <520522.patch.0589ad0939bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520522#discussion_r3407537813
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/review.yml b/.github/workflows/review.yml
> @@ -27,66 +29,69 @@ jobs:
> [...]
> +
> +            // The `bot` workflow reacts to comments with @NixOS/nixpkgs-merge-bot references, but might only
> +            // pick up a comment after up to 10 minutes. To give the user instant feedback, this job adds
> +            // a reaction to these comments.
> +            if (review.state !== 'DISMISSED') {
> +              await handleMergeComment({
> +                github,
> +                body: review.body, // This is still considered untrusted; handle with care.

```suggestion
                body: review.body,
```

Sure, it's network data. But we don't need to over-state that. No one is going to be evaluating API-returned strings; passing them around as normal strings is perfectly safe and normal.
