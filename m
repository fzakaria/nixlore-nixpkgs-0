From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.libusb-package: hardcode library path
Date: Wed, 18 Mar 2026 16:31:10 +0000
Message-ID: <500849.rc2954730531@nixpkgs.nixlore.dev>
In-Reply-To: <500849.rc2954715127@nixpkgs.nixlore.dev>
References: <500849@nixpkgs.nixlore.dev> <500849.rc2954715127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500849#discussion_r2954730531
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libusb-package/hardcode-libusb1-path.patch b/pkgs/development/python-modules/libusb-package/hardcode-libusb1-path.patch
> @@ -0,0 +1,48 @@
> [...]
> ++from pathlib import Path
> + from typing import (Any, Optional, TYPE_CHECKING)
> + 
> +-import importlib_resources
> +-
> + from ._version import version as __version__
> + 
> + if TYPE_CHECKING:

`importlib-resources` shouldn't be used anymore because `importlib.resources` exists. I think this is a positive change.
