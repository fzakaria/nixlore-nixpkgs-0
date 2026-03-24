From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ibind: init at 0.1.22
Date: Tue, 24 Mar 2026 20:41:24 +0000
Message-ID: <492576.rc2984143622@nixpkgs.nixlore.dev>
In-Reply-To: <492576.rc2928122896@nixpkgs.nixlore.dev>
References: <492576@nixpkgs.nixlore.dev> <492576.rc2928122896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492576#discussion_r2984143622
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ibind/default.nix b/pkgs/development/python-modules/ibind/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  ];
> +
> +  preCheck = ''
> +    # The file format is just wrong(?)
> +    # NOTE: already fixed upstream, remove when not needed anymore
> +    substituteInPlace "pytest.ini" \
> +      --replace-fail '[tool:pytest]' '[pytest]'
> +  '';

Why does this need to be `postPatch`? This section is only really used by tests, we just do a small tweak to make the tests run – it does not affect most of the build, so, in my opinion, it makes perfect sense to do it at the very last moment.
