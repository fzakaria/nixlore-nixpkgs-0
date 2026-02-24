From: "sincorchetes" <sincorchetes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: add agy compatibility symlink
Date: Tue, 24 Feb 2026 16:25:46 +0000
Message-ID: <493629.rc2848215059@nixpkgs.nixlore.dev>
In-Reply-To: <493629.rc2847295151@nixpkgs.nixlore.dev>
References: <493629@nixpkgs.nixlore.dev> <493629.rc2847295151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493629#discussion_r2848215059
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

> **gemini** and **agy** are two completely incompatible commands. Perhaps a small number of people who don't use antigravity at all will not be affected. I think that for most antigravity users, creating this kind of alias is unacceptable.
> 
> Additionally, I didn't see any suggestions symlink **gemini** into **agy** at [google-gemini/gemini-cli#15553](https://github.com/google-gemini/gemini-cli/issues/15553). Maybe you provide the wrong issue link?

I will go ahead and close this PR. I intended to align the Nixpkgs derivation with the official upstream behavior and the troubleshooting recommendations found in the community discussions. As stated in the linked issue (see [this specific comment](https://github.com/google-gemini/gemini-cli/issues/15553#issuecomment-3839805004)), the gemini-cli explicitly expects the agy binary to interface correctly with the Antigravity IDE.

For future reviews with other contributors, I would kindly suggest a more thorough check of the provided issue links and comments before dismissing them. The evidence therein clearly describes that agy is the expected alias and that creating this symlink is the standard resolution for the 'not found' error.

However, since the preference here is to prioritize individual shell PATH configurations over a standardized, out-of-the-box system environment in Nixpkgs, I will respect that stance. I'll maintain this fix in my local overlay. This PR will remain as a reference for any other NixOS users who encounter this same integration failure.
