From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] keepercommander: init at 17.1.3
Date: Fri, 29 Aug 2025 06:45:48 +0000
Message-ID: <438135.rc2309306507@nixpkgs.nixlore.dev>
In-Reply-To: <438135.patch.ecf2bdef9ad8@nixpkgs.nixlore.dev>
References: <438135@nixpkgs.nixlore.dev> <438135.patch.ecf2bdef9ad8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438135#discussion_r2309306507
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiortc/default.nix b/pkgs/development/python-modules/aiortc/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  ]
> +  ++ lib.optionals (pythonAtLeast "3.13") [
> +    audioop-lts
> +  ];
> +
> +  pythonImportsCheck = [ "aiortc" ];
> +
> +  dontCheckRuntimeDeps = true; # Avoid runtime dependency checks that may fail due to missing ffmpeg or other media libraries.

maybe provide those libraries in `checkInputs`?
