From: "mirdukkkkk" <mirdukkkkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] python3Packages.urllib3-future: skip failing tests
Date: Wed, 18 Nov 2026 19:37:20 +0000
Message-ID: <582462.rc4619722050@nixpkgs.nixlore.dev>
In-Reply-To: <582462.rc4580661344@nixpkgs.nixlore.dev>
References: <582462@nixpkgs.nixlore.dev> <582462.rc4580661344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582462#discussion_r4619722050
X-GitHub-Login: mirdukkkkk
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

Backported the upstream fixes (fe229e326a, test fix from 7adb310b64) and squashed
