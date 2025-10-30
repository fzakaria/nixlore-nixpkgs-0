From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gst-python: disable tests on darwin
Date: Thu, 30 Oct 2025 01:48:04 +0000
Message-ID: <456547.rc2476169246@nixpkgs.nixlore.dev>
In-Reply-To: <456547.rc2476125894@nixpkgs.nixlore.dev>
References: <456547@nixpkgs.nixlore.dev> <456547.rc2476125894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456547#discussion_r2476169246
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gst-python/default.nix b/pkgs/development/python-modules/gst-python/default.nix
> @@ -42,13 +45,6 @@ buildPythonPackage rec {
> [...]
> -    # The analytics tests often timeout under load on Darwin (e.g. on Hydra), so remove them
> -    substituteInPlace testsuite/meson.build --replace-fail \
> -      "['Test analytics', 'test_analytics.py', ['gst-plugins-bad/gst-libs/gst/analytics', 'gst-plugins-base/gst-libs/gst/video']]," \
> -      ""
> -  '';
> -
>    # Python 2.x is not supported.
>    disabled = !isPy3k;

fwiw [~5 years ago](https://github.com/NixOS/nixpkgs/pull/99345/files#diff-20b4fe29f32546130ecfde66c9b8eee1b686f41edf317c8781625a77561f2ac7R27-R29) and [~64 total instances left](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20%22disabled%20%3D%20!isPy3k%22&type=code) in nixpkgs (I agree with the proposal to remove, but could be done here or later depending on whether another force-push is required for another reason and possibly in its own separate commit).
