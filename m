From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.plotly: fix build with pytest 9 and numpy 2.4
Date: Wed, 25 Feb 2026 19:27:13 +0000
Message-ID: <493409.rc2854957886@nixpkgs.nixlore.dev>
In-Reply-To: <493409.rc2849793804@nixpkgs.nixlore.dev>
References: <493409@nixpkgs.nixlore.dev> <493409.rc2849793804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493409#discussion_r2854957886
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plotly/numpy-2.4-percentile-interpolation.patch b/pkgs/development/python-modules/plotly/numpy-2.4-percentile-interpolation.patch
> @@ -0,0 +1,44 @@
> [...]
> ++    if numpy_version >= (2, 0):
> ++        q2 = np.percentile(x, 50, method="linear")
> ++        q1 = np.percentile(x, 25, method="lower")
> ++        q3 = np.percentile(x, 75, method="higher")
> ++    else:
> ++        q2 = np.percentile(x, 50, interpolation="linear")
> ++        q1 = np.percentile(x, 25, interpolation="lower")
> ++        q3 = np.percentile(x, 75, interpolation="higher")

I adopted the patch verbatim from an [upstream PR](https://github.com/plotly/plotly.py/pull/5505) I didn't author myself, so that was actually less work. But sure, I've updated the patch :)
