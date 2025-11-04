From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/merge: improve merge operation and error messages
Date: Tue, 04 Nov 2025 11:46:10 +0000
Message-ID: <458412.rc2490201505@nixpkgs.nixlore.dev>
In-Reply-To: <458412.patch.1e6124a504ea@nixpkgs.nixlore.dev>
References: <458412@nixpkgs.nixlore.dev> <458412.patch.1e6124a504ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458412#discussion_r2490201505
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -291,6 +292,22 @@ async function handleMerge({
> [...]
> +          (await github.rest.users.getById({ account_id })).map(
> +            (user) => user.login,
> +          ),
> +        ),
> +      )
> +      body.push([
> +        '> [!TIP]',
> +        '> Maintainers of all touched packages are:',

This is fine, and repeats the wording from the checklist.

However, here it feels a bit awkward. Maybe it's ok to say something vague here, since the checklist itself has the explicit details?


What do you think of:
```suggestion
        '> Maintainers eligible to merge are:',
```
?
