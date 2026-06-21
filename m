From: "3j14" <3j14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitfourchette: init at 1.11.0
Date: Sun, 21 Jun 2026 19:34:35 +0000
Message-ID: <533880.rc3448956427@nixpkgs.nixlore.dev>
In-Reply-To: <533880.rc3448583258@nixpkgs.nixlore.dev>
References: <533880@nixpkgs.nixlore.dev> <533880.rc3448583258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533880#discussion_r3448956427
X-GitHub-Login: 3j14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitfourchette/package.nix b/pkgs/by-name/gi/gitfourchette/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    pytest-xdist
> +  ];
> +
> +  dontUseSetuptoolsCheck = true;
> +  checkPhase = ''
> +    runHook preCheck
> +    QT_QPA_PLATFORM=offscreen
> +    ${python3Packages.python.interpreter} test.py || true

I know... The test are failing, especially in the sandbox. Should I just entirely skip the upstream test suite then? I could add a `checkInputs`?
