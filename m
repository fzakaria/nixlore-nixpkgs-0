From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] setuptools-git-versioning: fix package version
Date: Mon, 04 Aug 2025 11:00:17 +0000
Message-ID: <430881.c3150125062@nixpkgs.nixlore.dev>
In-Reply-To: <430881@nixpkgs.nixlore.dev>
References: <430881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430881#issuecomment-3150125062
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have looked into why the package is using `0.0.1` as the version, and it is because nixpkgs deletes the `.git` directory of the project, thus it cannot possibly figure out the version of the package.
If we want to use the correct version, we should patch the `setup.py` logic.

Also, there's no need to remove `pyproject = true` because the pyproject logic falls back to using the setup.py file if there is no actual package info in `pyproject.toml`
