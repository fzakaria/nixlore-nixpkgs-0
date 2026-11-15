From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] python3Packages.urllib3-future: skip failing tests
Date: Sun, 15 Nov 2026 23:08:05 +0000
Message-ID: <582462.rc4580661344@nixpkgs.nixlore.dev>
In-Reply-To: <582462.patch.3b8e45d7d145@nixpkgs.nixlore.dev>
References: <582462@nixpkgs.nixlore.dev> <582462.patch.3b8e45d7d145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582462#discussion_r4580661344
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/urllib3-future/default.nix b/pkgs/development/python-modules/urllib3-future/default.nix
> @@ -80,6 +80,11 @@ buildPythonPackage rec {
>    disabledTestPaths = [
>      # test connects to the internet
>      "test/contrib/test_resolver.py::test_url_resolver"
> +
> +    # fail on multiple Python versions due to upstream issues.

Can't we fetch the upstream patches fixing them?
Or backport all version updates.
