From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script/bot: skip expired artifacts, log PR author; ci/github-script/reviewers: convert all usernames to lowercase
Date: Sat, 22 Nov 2025 18:49:09 +0000
Message-ID: <464046.rc2553300442@nixpkgs.nixlore.dev>
In-Reply-To: <464046.patch.1c38eed6aeb0@nixpkgs.nixlore.dev>
References: <464046@nixpkgs.nixlore.dev> <464046.patch.1c38eed6aeb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464046#discussion_r2553300442
X-GitHub-Login: wolfgangwalther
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

Not needed here, because this is just a filter for a bool-ish value.
