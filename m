From: "lunaticabs" <lunaticabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mat4py: init at 0.6.0
Date: Wed, 22 Oct 2025 12:03:29 +0000
Message-ID: <454464.c3432028201@nixpkgs.nixlore.dev>
In-Reply-To: <454464@nixpkgs.nixlore.dev>
References: <454464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454464#issuecomment-3432028201
X-GitHub-Login: lunaticabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The original source is prefered than pypi. You can search in nixpkgs repo, fetchPypi is less used compared to fetchFromGitHub/fetchFromGitLab.
> 
> Non blocking advice. It's common people have different preference.

Understood.

The reason I pay close attention to whether the source comes from PyPI or GitHub is due to a subtle but critical difference in the build artifacts of another dependency that mmpretrain relies on: model-index.

In the build result from GitHub, this package registers itself as a dependency named modelindex (without a hyphen). However, in the build result from PyPI, it registers itself as model-index (with a hyphen), even though the names written in their respective setup.py files are the same (with a hyphen).

This discrepancy directly impacts which name mmpretrain uses to locate this package as its dependency. This issue has been a significant point of struggle for me.

I guess that's because `fetchFromGithub` is slightly different from `fetchPypi`?
