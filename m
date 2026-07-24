From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: label pull requests by size
Date: Fri, 24 Jul 2026 14:09:30 +0000
Message-ID: <545087.rc3645902136@nixpkgs.nixlore.dev>
In-Reply-To: <545087.rc3645269440@nixpkgs.nixlore.dev>
References: <545087@nixpkgs.nixlore.dev> <545087.rc3645269440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545087#discussion_r3645902136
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

Cases to consider:
- #545047, `-50,+1` trivial change (we are deleting the file making the diff essentially trivial)
- #450500, 18 files changes (we have some case 50+ files hits!) but trivial removal
