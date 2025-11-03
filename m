From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/github-script/merge: two minor improvements
Date: Mon, 03 Nov 2025 08:55:11 +0000
Message-ID: <458020.rc2485728993@nixpkgs.nixlore.dev>
In-Reply-To: <458020.patch.5407abeb7d4d@nixpkgs.nixlore.dev>
References: <458020@nixpkgs.nixlore.dev> <458020.patch.5407abeb7d4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458020#discussion_r2485728993
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -10,13 +10,15 @@ function runChecklist({
>    user,
>    userIsMaintainer,
>  }) {
> -  const allByName = files.every(({ filename }) =>
> -    filename.startsWith('pkgs/by-name/'),
> +  const allByName = files.every(
> +    ({ filename }) =>
> +      filename.startsWith('pkgs/by-name/') && filename.split('/').length > 4,

I think this better covers the intent of the constraints.

W.r.t. https://github.com/NixOS/nixpkgs/pull/457652#discussion_r2484751355: I still think talking about "files" may be clearer than "packages" as this more closely reflects what we're actually checking. The current wording _is_ accurate (now), but could be misinterpreted to be about package rebuilds instead of file diffs.

Also: I wonder if a regex better represents what we're trying to enforce here? Albeit, `/` isn't a great regex delimiter when dealing with paths: `/pkgs\/by-name\/..\/.+\/.+/`.
