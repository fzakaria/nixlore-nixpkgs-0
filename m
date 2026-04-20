From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] radare2: 6.1.2 -> 6.1.4 , add updateScript, versionCheckHook
Date: Mon, 20 Apr 2026 17:57:08 +0000
Message-ID: <511014.rc3112652243@nixpkgs.nixlore.dev>
In-Reply-To: <511014.rc3112417811@nixpkgs.nixlore.dev>
References: <511014@nixpkgs.nixlore.dev> <511014.rc3112417811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511014#discussion_r3112652243
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ia/iaito/package.nix b/pkgs/by-name/ia/iaito/package.nix
> @@ -79,6 +80,10 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "-v";
> +  doInstallCheck = true;
> +

i left out the update script on purpose because i was under the assumption that iaito should never update without radare (i had it in before and i can add it again).
