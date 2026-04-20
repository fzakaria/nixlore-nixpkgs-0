From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/test-driver: deprecate referring to the only node via variable `machine`
Date: Mon, 20 Apr 2026 21:24:10 +0000
Message-ID: <511859.rc3113758228@nixpkgs.nixlore.dev>
In-Reply-To: <511859.patch.f3b69f2a7148@nixpkgs.nixlore.dev>
References: <511859@nixpkgs.nixlore.dev> <511859.patch.f3b69f2a7148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511859#discussion_r3113758228
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/__init__.py b/nixos/lib/test-driver/src/test_driver/__init__.py
> @@ -55,6 +56,29 @@ def writeable_dir(arg: str) -> Path:
>      return path
>  
>  
> +def formatwarning(

Could we drop all this code in favor of [`logging.captureWarnings`] (https://docs.python.org/3/library/logging.html#logging.captureWarnings)?
