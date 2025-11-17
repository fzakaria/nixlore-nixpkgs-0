From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: reduce dependencies
Date: Mon, 17 Nov 2025 03:14:04 +0000
Message-ID: <462455.rc2532532587@nixpkgs.nixlore.dev>
In-Reply-To: <462455.rc2532521728@nixpkgs.nixlore.dev>
References: <462455@nixpkgs.nixlore.dev> <462455.rc2532521728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462455#discussion_r2532532587
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -464,10 +464,12 @@ python.pkgs.buildPythonApplication rec {
>        beautifulsoup4
>        # Used in tests/scripts/test_check_config.py
>        colorlog
> +      # We only pick the mobile_app component's requirements we really need
> +      pynacl

Since python-matter-server depends on home-assistant-chip-wheels, which has a crazy number of dependencies, I actually think it's quite nice not to depend on the former.
