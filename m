From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.psutil_7_1: init at 7.1.2, home-assistant: pin psutil to 7.1.2 for systemmonitor
Date: Thu, 02 Apr 2026 22:14:02 +0000
Message-ID: <505924.rc3030619857@nixpkgs.nixlore.dev>
In-Reply-To: <505924.rc3030118796@nixpkgs.nixlore.dev>
References: <505924@nixpkgs.nixlore.dev> <505924.rc3030118796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505924#discussion_r3030619857
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psutil/7_1.nix b/pkgs/development/python-modules/psutil/7_1.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  # In addition to the issues listed above there are some that occure due to
> +  # our sandboxing which we can work around by disabling some tests:
> +  # - cpu_times was flaky on darwin
> +  # - the other disabled tests are likely due to sandboxing (missing specific errors)
> +  enabledTestPaths = [
> +    # Note: $out must be referenced as test import paths are relative
> +    "${placeholder "out"}/${python.sitePackages}/psutil/tests/test_system.py"

Can't simplify this one unfortunately — psutil 7.1.x has tests nested inside `psutil/tests/`, not at the top level like 7.2.x. Using a relative path means Python picks up the source `psutil/` dir which doesn't have the compiled C extensions, so it blows up with an ImportError on `_psutil_linux`. The `$out` path ensures pytest runs against the installed copy. Updated the comment to clarify. `postPatch` is gone though!
