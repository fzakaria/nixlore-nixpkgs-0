From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] within: init at 1.1.4
Date: Mon, 10 Nov 2025 22:48:29 +0000
Message-ID: <450469.rc2512232317@nixpkgs.nixlore.dev>
In-Reply-To: <450469.patch.9822b4ff4b12@nixpkgs.nixlore.dev>
References: <450469@nixpkgs.nixlore.dev> <450469.patch.9822b4ff4b12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450469#discussion_r2512232317
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/within/package.nix b/pkgs/by-name/wi/within/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "sjmulder";
> +    repo = "within";
> +    tag = finalAttrs.version;
> +    hash = "sha256-UyOgEe07K1LW5IbB7ngxelp+9Njq/NPPkWw3sxAQyVY=";
> +  };
> +

Considering that you construct `src` by passing `finalAttrs.version` to `fetchFromGitHub`, it would be great to add some version checks. This will mitigate the security concern in issue #310373.
Since `within` doesn't print version information, we could improvise our own check with `CHANGELOG.md`:
```suggestion

  changelogPath = "CHANGELOG.md";
  checkVersionFromChangeLog = ''
    read -r < "$changelogPath"
    if [[ "''${REPLY:0:''${#version}+1}" == "$version " ]]; then
      echo "Found $version at the beginning of changelog $changelogPath"
    else
      echo "ERROR: $name: Changelog $changelogPath does not begin with $version"
      exit 1
    fi
  '';
  # If within supports `--help` or `--version`, we could switch to `versionCheckHook` without changing the name of the switch.
  dontVersionCheck = lib.match "^[0-9]([.][0-9]+)+" finalAttrs.version == null;
  preBuildPhases = lib.optional (!finalAttrs.dontVersionCheck) "checkVersionFromChangeLog";

```
