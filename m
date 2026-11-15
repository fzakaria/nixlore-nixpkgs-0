From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.datalab-platform: 1.2.2 -> 1.4.1
Date: Sun, 15 Nov 2026 19:12:39 +0000
Message-ID: <586824.rc4579797225@nixpkgs.nixlore.dev>
In-Reply-To: <586824.patch.4843976adf07@nixpkgs.nixlore.dev>
References: <586824@nixpkgs.nixlore.dev> <586824.patch.4843976adf07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586824#discussion_r4579797225
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datalab-platform/default.nix b/pkgs/development/python-modules/datalab-platform/default.nix
> @@ -40,65 +44,74 @@
> [...]
>      sigima
> +    sigimax
>      uvicorn
> +
> +    # test dependencies - required for bin/datalab-tests
> +    pytest
> +    httpx2
> +    pyyaml

Just a question: Does the build fail if these are not installed? Because this increases the closure size a lot, and I'd let users handle these extra dependencies if they really need to run this `datalab-tests` binary.
