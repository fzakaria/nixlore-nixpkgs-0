From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: reduce dependencies
Date: Mon, 17 Nov 2025 03:05:23 +0000
Message-ID: <462455.rc2532521728@nixpkgs.nixlore.dev>
In-Reply-To: <462455.patch.3b49b8934cf8@nixpkgs.nixlore.dev>
References: <462455@nixpkgs.nixlore.dev> <462455.patch.3b49b8934cf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462455#discussion_r2532521728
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

The only difference between this and including `"mobile_app"` below is python-matter-server as everything else is already in `dependencies`. Maybe it's not worth it to get rid of that?
