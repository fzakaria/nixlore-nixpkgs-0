From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krr: 1.7.1 -> 1.28.0
Date: Fri, 24 Jul 2026 05:46:13 +0000
Message-ID: <502031.rc3643184272@nixpkgs.nixlore.dev>
In-Reply-To: <502031.rc3637573680@nixpkgs.nixlore.dev>
References: <502031@nixpkgs.nixlore.dev> <502031.rc3637573680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502031#discussion_r3643184272
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prometrix/default.nix b/pkgs/development/python-modules/prometrix/default.nix
> @@ -3,44 +3,47 @@
> [...]
>  buildPythonPackage {
>    pname = "prometrix";
> -  version = "0.1.18-unstable-2024-04-30";
> +  version = "0.2.11-unstable-2026-03-11";
>    pyproject = true;
>  
> +  # pydantic v1 compatibility shim used by prometrix fails to infer types
> +  # under Python 3.14's deferred annotation evaluation (PEP 649).

I retested this against the current nixpkgs HEAD before opening an upstream issue. `python314Packages.prometrix` now builds successfully on Python 3.14, so I removed the obsolete disable and comment instead.
