From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/github-script/merge: various improvements
Date: Sun, 02 Nov 2025 10:51:05 +0000
Message-ID: <457652.rc2484753533@nixpkgs.nixlore.dev>
In-Reply-To: <457652.patch.84d6678f3bfd@nixpkgs.nixlore.dev>
References: <457652@nixpkgs.nixlore.dev> <457652.patch.84d6678f3bfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457652#discussion_r2484753533
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -45,19 +27,39 @@ async function runChecklist({ github, context, pull_request, maintainers }) {
> [...]
> +  }
> +
> +  if (user) {
> +    checklist[
> +      `${user.login} is a member of [@NixOS/nixpkgs-maintainers](https://github.com/orgs/NixOS/teams/nixpkgs-maintainers).`
> +    ] = userIsMaintainer
> +    if (allByName) {
> +      // We can only determine the below, if all packages are in by-name, since

```suggestion
      // We can only determine the below, if all files are in by-name, since
```

```suggestion
      // We can only determine the below, if all files are by-name packages, since
```

```suggestion
      // We can only determine the below, if all files are in pkgs/by-name, since
```
