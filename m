From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitfourchette: init at 1.11.0
Date: Sun, 30 Aug 2026 01:02:22 +0000
Message-ID: <533880.rc3888123301@nixpkgs.nixlore.dev>
In-Reply-To: <533880.patch.0b63acf0db65@nixpkgs.nixlore.dev>
References: <533880@nixpkgs.nixlore.dev> <533880.patch.0b63acf0db65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533880#discussion_r3888123301
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitfourchette/package.nix b/pkgs/by-name/gi/gitfourchette/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +  ];
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    # Setting CI increases the timeout of some test to 20 seconds.
> +    export CI=1
> +    export QT_PLUGIN_PATH="${lib.makeSearchPath qt6.qtbase.qtPluginPrefix [ qt6.qtsvg ]}"
> +    ${python3Packages.python.interpreter} test.py \

Please use pytestCheckHook over this custom wrapper
