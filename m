From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Sun, 12 Oct 2025 09:05:17 +0000
Message-ID: <451168.rc2423423708@nixpkgs.nixlore.dev>
In-Reply-To: <451168.rc2423201029@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev> <451168.rc2423201029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#discussion_r2423423708
X-GitHub-Login: wolfgangwalther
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

This case would be `PackageInWrongShard` here:

https://github.com/NixOS/nixpkgs-vet/blob/main/src/problem/npv_142.rs
