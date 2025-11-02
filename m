From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/github-script/merge: various improvements
Date: Sun, 02 Nov 2025 10:55:42 +0000
Message-ID: <457652.rc2484755246@nixpkgs.nixlore.dev>
In-Reply-To: <457652.patch.84d6678f3bfd@nixpkgs.nixlore.dev>
References: <457652@nixpkgs.nixlore.dev> <457652.patch.84d6678f3bfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457652#discussion_r2484755246
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -98,15 +104,34 @@ async function handleMerge({
> [...]
>    const pull_number = pull_request.number
>  
> -  const { checklist, eligible, result } = await runChecklist({
> -    github,
> -    context,
> -    pull_request,
> -    maintainers,
> +  function cache(team_slug) {

```suggestion
  function getTeamMembers(team_slug) {
```
