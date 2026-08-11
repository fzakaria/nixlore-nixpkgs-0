From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [26.05] pcloud: 2.1.0 -> 2.2.1
Date: Tue, 11 Aug 2026 20:13:02 +0000
Message-ID: <551560.c5258313725@nixpkgs.nixlore.dev>
In-Reply-To: <551560@nixpkgs.nixlore.dev>
References: <551560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551560#issuecomment-5258313725
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going by https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests:

> ### Automatically backporting changes
> 
> > [!Note]
> > You have to be a [Nixpkgs maintainer](./maintainers) to automatically create a backport pull request.
> 
> Add the [`backport release-YY.MM` label](https://github.com/NixOS/nixpkgs/labels?q=backport) to the PR on the `master` branch.
> This will cause [a GitHub Action](.github/workflows/backport.yml) to open a new PR to the `release-YY.MM` branch a few minutes later.
> This can be done on both open or already merged pull requests.

So a maintainer has to pick the appropriate label on the sidebar (cog/gear next to all the already existing labels), search for "backport release-26.05" and apply it. 

Never tried it myself, because it hadn't come up with the packages I maintain. What *shouldn't* work is applying the label to only the newest update PR, because there would be one commit missing, so no clean cherry-pick.

You could try and pick the first update PR and apply that label: https://github.com/NixOS/nixpkgs/pull/528765. Once that's picked up and applied to the 26.05 release, do the same for the new one. 

I might be wrong but that's my current mental model.
