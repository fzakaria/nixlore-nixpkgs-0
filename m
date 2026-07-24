From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: label pull requests by size
Date: Fri, 24 Jul 2026 12:21:39 +0000
Message-ID: <545087.rc3645269440@nixpkgs.nixlore.dev>
In-Reply-To: <545087.patch.58b30cb5f3d2@nixpkgs.nixlore.dev>
References: <545087@nixpkgs.nixlore.dev> <545087.patch.58b30cb5f3d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545087#discussion_r3645269440
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/pr-size.js b/ci/github-script/pr-size.js
> @@ -0,0 +1,45 @@
> [...]
> +    maxChangedLines: 1000,
> +    maxChangedFiles: 50,
> +  },
> +  {
> +    label: '7.size: XL',
> +    maxChangedLines: Infinity,
> +    maxChangedFiles: Infinity,
> +  },

Is there any justification behind theses numbers? I'd like to see concrete number about them, maybe by classifying a few thousand pr from the backlog (you can easily retrieve them using the github API).

Imho a lot of r-ryantm pr will be 2 line, to change `version` & `hash` so maybe there is a line to put on it?

How would a pr changing 100 file with 1 line each be classified (eg. a treewide or maintainer drop). `XL` may not convey the proper information about it, especially if the diff is really repetitive
