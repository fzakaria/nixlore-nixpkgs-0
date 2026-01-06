From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mistral-vibe: init at 1.3.3
Date: Tue, 06 Jan 2026 02:42:16 +0000
Message-ID: <474854.rc2663391139@nixpkgs.nixlore.dev>
In-Reply-To: <474854.patch.083c5d20011a@nixpkgs.nixlore.dev>
References: <474854@nixpkgs.nixlore.dev> <474854.patch.083c5d20011a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474854#discussion_r2663391139
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mistral-vibe/package.nix b/pkgs/by-name/mi/mistral-vibe/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +    writableTmpDirAsHomeHook
> +  ];
> +  versionCheckProgramArg = "--version";
> +  versionCheckKeepEnvironment = [ "HOME" ];
> +  pytestFlags = [ "tests/cli/test_clipboard.py" ];
> +
> +  disabledTests = [
> +    # AssertionError: assert '/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh:

The hardcoded store path causes

```nix
pkgs.fetchFromGitHub {
  owner = "NixOS";
  repo = "nixpkgs";
  rev = "94a01f0d6cab267ce24d662b77ba6b2a9933a3e9";
  hash = "";
}
```

to fail with

```
error: the fixed-output derivation '/nix/store/k9blc69hymk2mhl0fyhbhr8rgv4rcn84-source.drv' must not reference store paths but 1 such references were found:
         /nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3
```

Fixed in

* https://github.com/NixOS/nixpkgs/pull/477343

Discussed in

* https://github.com/NixOS/nixpkgs/issues/477566
