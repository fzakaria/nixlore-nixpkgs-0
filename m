From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/merge: disallow committers from using merge bot
Date: Thu, 27 Nov 2025 12:30:01 +0000
Message-ID: <464170.rc2568442832@nixpkgs.nixlore.dev>
In-Reply-To: <464170.patch.fda76dad92d9@nixpkgs.nixlore.dev>
References: <464170@nixpkgs.nixlore.dev> <464170.patch.fda76dad92d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464170#discussion_r2568442832
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -59,27 +67,33 @@ function runChecklist({
> [...]
> -        eligible.has(user.id)
> +        relevantMaintainers.has(user.id)
>      }
>    } else {
>      // This is only used when no user is passed, i.e. for labeling.
> -    checklist['PR has maintainers eligible to merge.'] = eligible.size > 0
> +    checklist[
> +      'PR has non-committer maintainers eligible to merge with the merge bot.'

```suggestion
      'PR has non-committer maintainers eligible to merge using the merge bot.'
```

Or


```suggestion
      'PR has non-committer maintainers eligible to use the merge bot.'
```
