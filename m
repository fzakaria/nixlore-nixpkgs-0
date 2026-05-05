From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/lint-commits: confirm Git names/emails are present
Date: Tue, 05 May 2026 06:34:50 +0000
Message-ID: <516199.rc3186457788@nixpkgs.nixlore.dev>
In-Reply-To: <516199.patch.4d776b467032@nixpkgs.nixlore.dev>
References: <516199@nixpkgs.nixlore.dev> <516199.patch.4d776b467032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516199#discussion_r3186457788
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/lint-commits.js b/ci/github-script/lint-commits.js
> @@ -152,4 +165,59 @@ async function checkCommitMessages({ github, context, core, repoPath }) {
> [...]
> +        `Commit ${commit.sha}'s git fields passed our automated checks!`,
> +      )
> +    }
> +  }
> +
> +  if (failures.size !== 0) {
> +    core.error(
> +      'Please add the missing fields in order to not break Jujutsu users. ' +

I don't think we need to give a specific reason here. Jujutsu could be mentioned in the commit or PR for posterity,[^1] but the error message itself doesn't need to justify itself (and the justification could change over time).
```suggestion
      'Please add the missing commit metadata fields. ' +
```

[^1]: it already is
