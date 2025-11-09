From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: fix "needs: reviewer" label being removed after self review
Date: Sun, 09 Nov 2025 13:24:37 +0000
Message-ID: <460048.rc2508029947@nixpkgs.nixlore.dev>
In-Reply-To: <460048.patch.eb8cfea79d7c@nixpkgs.nixlore.dev>
References: <460048@nixpkgs.nixlore.dev> <460048.patch.eb8cfea79d7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460048#discussion_r2508029947
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
> @@ -212,13 +212,14 @@ module.exports = async ({ github, context, core, dry }) => {
>  
>      // Check for any human reviews other than GitHub actions and other GitHub apps.
>      // Accounts could be deleted as well, so don't count them.
> +    // And ignore reviews from the author, as they can never approve the PR.

I think we can better integrate this into the original comment:

```suggestion
     // Check for any human reviews other than the PR author, GitHub actions and other GitHub apps.
     // Accounts could be deleted as well, so don't count them.
```
