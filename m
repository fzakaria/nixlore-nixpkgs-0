From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voiceio: init at 1.17.2
Date: Mon, 09 Nov 2026 19:28:39 +0000
Message-ID: <585022.rc4517017601@nixpkgs.nixlore.dev>
In-Reply-To: <585022.patch.a0346f9c3681@nixpkgs.nixlore.dev>
References: <585022@nixpkgs.nixlore.dev> <585022.patch.a0346f9c3681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585022#discussion_r4517017601
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voiceio/package.nix b/pkgs/by-name/vo/voiceio/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +    pynput
> +    pystray
> +    pillow
> +  ];
> +
> +  systemPython = python3.withPackages (ps: runtimeDeps ++ [ ps.pygobject3 ]);
> +in
> +py.buildPythonApplication rec {

The rec pattern is best avoided in favor of the finalAttrs pattern
