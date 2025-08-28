From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcbeautify: 2.27.0 -> 3.1.1
Date: Thu, 28 Aug 2025 11:36:12 +0000
Message-ID: <437876.rc2307135801@nixpkgs.nixlore.dev>
In-Reply-To: <437876.rc2307124069@nixpkgs.nixlore.dev>
References: <437876@nixpkgs.nixlore.dev> <437876.rc2307124069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437876#discussion_r2307135801
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xc/xcbeautify/package.nix b/pkgs/by-name/xc/xcbeautify/package.nix
> @@ -2,42 +2,75 @@
> [...]
> +    installBin xcbeautify
>  
>      runHook postInstall
>    '';
>  
> +  passthru.updateScript = writeShellScript "update-xcbeautify" ''
> +    version=$(nix eval --raw --file . xcbeautify.version)
> +    latestVersion=$(curl ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} --fail --silent https://api.github.com/repos/cpisciotta/xcbeautify/releases/latest | ${lib.getExe jq} --raw-output .tag_name)

The nix-community's nixpkgs-update runs on Linux, nix-update cannot be used if the software only supports Darwin.
