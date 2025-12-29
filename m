From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mistral-vibe: init at 1.3.3
Date: Mon, 29 Dec 2025 13:21:11 +0000
Message-ID: <474854.rc2650958463@nixpkgs.nixlore.dev>
In-Reply-To: <474854.rc2650747440@nixpkgs.nixlore.dev>
References: <474854@nixpkgs.nixlore.dev> <474854.rc2650747440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474854#discussion_r2650958463
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mistral-vibe/package.nix b/pkgs/by-name/mi/mistral-vibe/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +  ];
> +  versionCheckProgramArg = "--version";
> +  versionCheckKeepEnvironment = [ "HOME" ];
> +  pytestFlags = [ "tests/cli/test_clipboard.py" ];
> +
> +  disabledTests = [
> +    # AssertionError: assert '/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh:
> +    # warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8): No such file or directory\n' == ''

Yes, the whole thing is an  `AssertionError` where it expects the command output to be empty, whereas in practice it contains this warning.
