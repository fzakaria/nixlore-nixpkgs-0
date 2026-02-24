From: "sincorchetes" <sincorchetes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: add agy compatibility symlink
Date: Tue, 24 Feb 2026 14:33:49 +0000
Message-ID: <493629.rc2847531107@nixpkgs.nixlore.dev>
In-Reply-To: <493629.rc2847295151@nixpkgs.nixlore.dev>
References: <493629@nixpkgs.nixlore.dev> <493629.rc2847295151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493629#discussion_r2847531107
X-GitHub-Login: sincorchetes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
> @@ -109,6 +109,12 @@ buildNpmPackage (finalAttrs: {
>      runHook postInstall
>    '';
>  
> +  postInstall = ''
> +    # Create the 'agy' symlink for compatibility with tools expecting that name

That is a fair question. My rationale for adding the agy symlink to the gemini-cli package instead of the IDE is to maintain tool independence.

While Antigravity is the primary consumer of the agy alias right now, other integrations (such as editor plugins or scripts) might also expect this binary name based on the upstream ecosystem's conventions. By including the symlink in the base package, we ensure that gemini-cli remains fully compatible with any tool that expects the agy interface, without bloating the IDE wrapper or forcing users to install a specific IDE to get the correct CLI alias.
