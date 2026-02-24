From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.plotly: fix build with pytest 9 and numpy 2.4
Date: Tue, 24 Feb 2026 22:10:17 +0000
Message-ID: <493409.rc2849793804@nixpkgs.nixlore.dev>
In-Reply-To: <493409.patch.17f772d62c58@nixpkgs.nixlore.dev>
References: <493409@nixpkgs.nixlore.dev> <493409.patch.17f772d62c58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493409#discussion_r2849793804
X-GitHub-Login: GaetanLepage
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

I don't think we should bother supporting numpy<2.0.
Just go for the straightforward patch.
