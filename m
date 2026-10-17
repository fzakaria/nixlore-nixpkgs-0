From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rea: init at 6.5.0
Date: Sat, 17 Oct 2026 17:27:58 +0000
Message-ID: <574658.rc4303726520@nixpkgs.nixlore.dev>
In-Reply-To: <574658.patch.1705388b713c@nixpkgs.nixlore.dev>
References: <574658@nixpkgs.nixlore.dev> <574658.patch.1705388b713c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574658#discussion_r4303726520
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rea/package.nix b/pkgs/by-name/re/rea/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +    # dist/ in the npm tarball is already built
> +    dontNpmBuild = true;
> +
> +    # engines: ^22.19.0 || ^24.11.0 || >=26.0.0
> +    nodejs = nodejs_24;
> +
> +    nativeBuildInputs = [ makeWrapper ];

The bundled skill fits `installAgentSkills`, and the CLI generates completions for bash, fish, nushell, and zsh. The repo's other `.agents/skills` are dev-facing, so the hook's automatic glob is turned off and only the shipped skill is installed.

```suggestion
    nativeBuildInputs =
      [
        installAgentSkills
        installShellFiles
      ]
      ++ lib.optional stdenv.hostPlatform.isLinux makeWrapper;

    # The repo ships dev-facing skills under .agents/skills; only the bundled
    # user-facing one belongs in $out/share/skills.
    dontInstallAgentSkills = true;
```
