From: "Videl" <Videl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cortex-tools: init at 0.11.3
Date: Tue, 22 Jul 2025 16:59:59 +0000
Message-ID: <427168.rc2223246248@nixpkgs.nixlore.dev>
In-Reply-To: <427168.rc2222816607@nixpkgs.nixlore.dev>
References: <427168@nixpkgs.nixlore.dev> <427168.rc2222816607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427168#discussion_r2223246248
X-GitHub-Login: Videl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cortex-tools/package.nix b/pkgs/by-name/co/cortex-tools/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  ];
> +  versionCheckProgramArg = "version";
> +  doCheck = true;
> +
> +  passthru.updateScript = gitUpdater {
> +    url = "https://github.com/grafana/cortex-tools.git";
> +    rev-prefix = "v";
> +  };

It tells me this when I build manually:
```
Executing versionCheckPhase
Successfully managed to find version 0.11.3 in the output of the command /nix/store/z8z0af1l6zqlzcj9czx96ncwz2g1kr5g-cortex-tools-0.11.3/bin/cortextool version
version v0.11.3
checking latest version... unable to fetch the latest version from GitHub
Finished versionCheckPhase
```
But when I start the script manually, it seems to work.. so I added it anyway:

```
nix-update cortex-tools
[...]
fetch https://github.com/grafana/cortex-tools/releases.atom
Not updating version, already 0.11.3
Package maintainers:
  - Thibaut Smith (@videl)
$ git -C ...nixpkgs/pkgs/by-name/co/cortex-tools/package.nix
```
