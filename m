From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vigra: 1.12.1 -> 1.12.2
Date: Sat, 30 Aug 2025 16:16:19 +0000
Message-ID: <438583.rc2312007161@nixpkgs.nixlore.dev>
In-Reply-To: <438583.patch.eb60a3b59a89@nixpkgs.nixlore.dev>
References: <438583@nixpkgs.nixlore.dev> <438583.patch.eb60a3b59a89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438583#discussion_r2312007161
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vigra/default.nix b/pkgs/development/libraries/vigra/default.nix
> @@ -69,14 +66,18 @@ stdenv.mkDerivation (finalAttrs: {
>          doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
>        });
>      };
> +    updateScript = writeShellScript "update-vigra" ''
> +      latestVersion=$(curl ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} --fail --silent https://api.github.com/repos/ukoethe/vigra/releases/latest | ${lib.getExe jq} --raw-output .tag_name | sed -E 's/Version-([0-9]+)-([0-9]+)-([0-9]+)/\1.\2.\3/')
> +      ${lib.getExe nix-update} vigra --version $latestVersion
> +    '';

How about splitting the `updateScript` part into its own commit before the version bump? That would make it easier to test.

BTW, how does it get the GITHUB_TOKEN?
