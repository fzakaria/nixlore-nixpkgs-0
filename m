From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.cable_modem_monitor: 3.14.0-beta.21 -> 3.14.1
Date: Sat, 10 Oct 2026 12:09:45 +0000
Message-ID: <571759.rc4237560678@nixpkgs.nixlore.dev>
In-Reply-To: <571759.patch.98e866c6965b@nixpkgs.nixlore.dev>
References: <571759@nixpkgs.nixlore.dev> <571759.patch.98e866c6965b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571759#discussion_r4237560678
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/cable_modem_monitor/package.nix b/pkgs/servers/home-assistant/custom-components/cable_modem_monitor/package.nix
> @@ -82,11 +87,15 @@ buildHomeAssistantComponent rec {
> [...]
>      pytestCheckHook
>      pytest-homeassistant-custom-component
>    ];
>  
> -  passthru.updateScript = nix-update-script { extraArgs = [ "--version=unstable" ]; };
> +  disabledTestPaths = [
> +    # test using `git rev-parse` requires .git
> +    "tests/lib/test_check_markdown_links.py::test_repo_markdown_links_all_resolve"

Do we need git then if we skip this test?
