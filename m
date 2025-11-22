From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script/bot: skip expired artifacts, log PR author; ci/github-script/reviewers: convert all usernames to lowercase
Date: Sat, 22 Nov 2025 20:05:47 +0000
Message-ID: <464046.rc2553331101@nixpkgs.nixlore.dev>
In-Reply-To: <464046.rc2553300442@nixpkgs.nixlore.dev>
References: <464046@nixpkgs.nixlore.dev> <464046.rc2553300442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464046#discussion_r2553331101
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/reviewers.js b/ci/github-script/reviewers.js
> @@ -43,9 +43,9 @@ async function handleReviewers({
>  
>    const users = new Set([
>      ...(await Promise.all(
> -      maintainers.map(async (id) => (await getUser(id)).login),
> +      maintainers.map(async (id) => (await getUser(id)).login.toLowerCase()),
>      )),
> -    ...owners.filter((handle) => handle && !handle.includes('/')),
> +    ...owners.filter((handle) => handle.toLowerCase() && !handle.includes('/')),

I assume "here" meant only line 48 (and not 46)? I've moved it to a map() outside of the filter.
