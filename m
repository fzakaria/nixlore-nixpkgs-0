From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.psutil_7_1: init at 7.1.2, home-assistant: pin psutil to 7.1.2 for systemmonitor
Date: Thu, 02 Apr 2026 20:13:07 +0000
Message-ID: <505924.rc3030118796@nixpkgs.nixlore.dev>
In-Reply-To: <505924.patch.1c66dc1e45b9@nixpkgs.nixlore.dev>
References: <505924@nixpkgs.nixlore.dev> <505924.patch.1c66dc1e45b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505924#discussion_r3030118796
X-GitHub-Login: dotlambda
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

```suggestion
    "tests/test_system.py"
```
but the comment doesn't really explain why all other tests are disabled
