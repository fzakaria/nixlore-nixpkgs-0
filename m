From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/github-script/merge: two minor improvements
Date: Mon, 03 Nov 2025 11:10:46 +0000
Message-ID: <458020.rc2486107873@nixpkgs.nixlore.dev>
In-Reply-To: <458020.rc2485728993@nixpkgs.nixlore.dev>
References: <458020@nixpkgs.nixlore.dev> <458020.rc2485728993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458020#discussion_r2486107873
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

> Does that make it better or worse?

Much clearer! Sorry we went round in circles so much over such a trivial detail
