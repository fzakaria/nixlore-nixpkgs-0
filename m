From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mavproxy: Fix usage
Date: Mon, 13 Apr 2026 11:46:00 +0000
Message-ID: <509509.rc3072751204@nixpkgs.nixlore.dev>
In-Reply-To: <509509.patch.e2b7c5448a74@nixpkgs.nixlore.dev>
References: <509509@nixpkgs.nixlore.dev> <509509.patch.e2b7c5448a74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509509#discussion_r3072751204
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/mavproxy/default.nix b/pkgs/applications/science/robotics/mavproxy/default.nix
> @@ -27,6 +28,9 @@ buildPythonApplication rec {
>      hash = "sha256-1/bp3vlCXt4Hg36zwMKSzPSxW7xlxpfx2o+2uQixdos=";
>    };
>  
> +  # mavproxy tries to import future, which is only needed for python 2
> +  patches = [ ./remove-future.patch ];

- There's an existing patch upstream: https://github.com/ArduPilot/MAVProxy/commit/db52f3f5d1991942026c00b51a3ce1ce85998cbd. Can we fetch that instead?
- I'd also suggest adding `pythonImportsCheck` and/or `versionCheckHook` as a smoke test to prevent this from happening in the future.
