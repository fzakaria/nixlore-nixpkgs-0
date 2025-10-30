From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gst-python: disable tests on darwin
Date: Thu, 30 Oct 2025 01:07:58 +0000
Message-ID: <456547.rc2476125894@nixpkgs.nixlore.dev>
In-Reply-To: <456547.patch.db781ef3e131@nixpkgs.nixlore.dev>
References: <456547@nixpkgs.nixlore.dev> <456547.patch.db781ef3e131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456547#discussion_r2476125894
X-GitHub-Login: sarahec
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

I'm not sure we need these two lines anymore. The set of supported python 2.x packages here is tiny.
