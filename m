From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/test-driver: deprecate referring to the only node via variable `machine`
Date: Sat, 25 Apr 2026 12:12:25 +0000
Message-ID: <511859.rc3141917185@nixpkgs.nixlore.dev>
In-Reply-To: <511859.rc3113758228@nixpkgs.nixlore.dev>
References: <511859@nixpkgs.nixlore.dev> <511859.rc3113758228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511859#discussion_r3141917185
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/__init__.py b/nixos/lib/test-driver/src/test_driver/__init__.py
> @@ -55,6 +56,29 @@ def writeable_dir(arg: str) -> Path:
>      return path
>  
>  
> +def formatwarning(

> Specifically, a warning will be formatted using warnings.formatwarning() and the resulting string logged to a logger named 'py.warnings' with a severity of WARNING.

We need a custom logger implementation on top so we cannot use the current logging infrastructure. I believe it makes more sense to revisit this code-path in https://github.com/NixOS/nixpkgs/pull/509687.
