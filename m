From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-pattern-library: fix build, add missing dependency
Date: Sat, 06 Sep 2025 20:30:57 +0000
Message-ID: <439864.r3193886123@nixpkgs.nixlore.dev>
In-Reply-To: <439864@nixpkgs.nixlore.dev>
References: <439864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439864#pullrequestreview-3193886123
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the PR.

From what I can see, `jinja2` is [not a direct dependency of django-pattern-library](https://github.com/torchbox/django-pattern-library/blob/main/pyproject.toml), but is transitive through `mkdocs`, which is only used as dev dependency (to run the tests).

Could you please update your PR to add `mkdocs` as a check dependency instead of jinja2 as runtime dependency?
