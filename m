From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: rework provider code generation
Date: Sun, 01 Mar 2026 14:21:37 +0000
Message-ID: <495392.rc2869127485@nixpkgs.nixlore.dev>
In-Reply-To: <495392.patch.bf8d7f18033f@nixpkgs.nixlore.dev>
References: <495392@nixpkgs.nixlore.dev> <495392.patch.bf8d7f18033f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495392#discussion_r2869127485
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -154,14 +155,34 @@ let
> [...]
> +            hostPython3 =
> +              runCommand "nvim-host-${python3Env.name}"
> +                {
> +                  nativeBuildInputs = [
> +                    makeWrapper
> +                  ];
> +                  preferLocalBuild = true;
> +                }

```suggestion
              runCommandLocal "nvim-host-${python3Env.name}"
                {
                  nativeBuildInputs = [
                    makeWrapper
                  ];
                }
```
