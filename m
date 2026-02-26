From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mitmproxy: fix build error and aioquic dependency issue
Date: Thu, 26 Feb 2026 18:20:33 +0000
Message-ID: <494138.rc2860618502@nixpkgs.nixlore.dev>
In-Reply-To: <494138.patch.5b77ac046cb8@nixpkgs.nixlore.dev>
References: <494138@nixpkgs.nixlore.dev> <494138.patch.5b77ac046cb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494138#discussion_r2860618502
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
> @@ -37,6 +40,18 @@
> [...]
> +  aioquic' = aioquic.overrideAttrs (old: rec {
> +    version = "1.2.0";
> +    src = fetchPypi {
> +      pname = "aioquic";
> +      inherit version;
> +      hash = "sha256-+RJjuz9xlIxciRW01Q7jcABPIKQW9n+rPcyQVWx+cZk=";
> +    };
> +  });

It was recently pointed out to me (in https://github.com/NixOS/nixpkgs/pull/478074#discussion_r2824253865 with reference to https://github.com/NixOS/nixpkgs/pull/421201) that for version-pinning I should create a separate `python3Packages.foobar_123` package instead of overriding package attributes like this.  Does this also apply here, or is overriding fine in this case?
