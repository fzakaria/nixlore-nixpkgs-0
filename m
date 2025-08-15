From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Full: obsolete and remove
Date: Fri, 15 Aug 2025 22:51:30 +0000
Message-ID: <433833.rc2279999326@nixpkgs.nixlore.dev>
In-Reply-To: <433833.rc2278564069@nixpkgs.nixlore.dev>
References: <433833@nixpkgs.nixlore.dev> <433833.rc2278564069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433833#discussion_r2279999326
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tkinter/default.nix b/pkgs/development/python-modules/tkinter/default.nix
> @@ -1,34 +1,86 @@
> [...]
> +    runHook preCheck
> +    xvfb-run -w 10 -s "-screen 0 1920x1080x24" \
> +      python -m unittest test.test_tkinter
> +
> +    runHook postCheck
> +  '';
> +
> +  passthru.tests.unittests = tkinter.overridePythonAttrs { doCheck = true; };

This is the reason why I moved test execution into passthru. I'm not sure how to resolve those.
