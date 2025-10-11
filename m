From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Sat, 11 Oct 2025 23:04:39 +0000
Message-ID: <451168.rc2423201029@nixpkgs.nixlore.dev>
In-Reply-To: <451168.patch.89ace76ff11e@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev> <451168.patch.89ace76ff11e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#discussion_r2423201029
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -0,0 +1,249 @@
> [...]
> +    pull_number,
> +    per_page: 100,
> +  })
> +
> +  const packages = new Set(
> +    files
> +      .filter(({ filename }) => filename.startsWith('pkgs/by-name/'))
> +      .map(({ filename }) => filename.split('/')[3]),

is `pkgs/by-name/fo/bar` an issue?
