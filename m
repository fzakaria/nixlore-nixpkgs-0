From: "sincorchetes" <sincorchetes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: add agy compatibility symlink
Date: Tue, 24 Feb 2026 15:22:37 +0000
Message-ID: <493629.rc2847828091@nixpkgs.nixlore.dev>
In-Reply-To: <493629.rc2847295151@nixpkgs.nixlore.dev>
References: <493629@nixpkgs.nixlore.dev> <493629.rc2847295151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493629#discussion_r2847828091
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

I appreciate the feedback, but I would like to clarify why this alias is necessary based on upstream documentation and issue reports.

According to the official discussion in google-gemini/gemini-cli#15553, the tool explicitly expects a binary named agy to interface with the Antigravity environment. Without this symlink, the CLI fails to detect the IDE, effectively breaking the primary integration for NixOS users.

Regarding the concern about 'strange behavior' or naming collisions: I have verified that there is currently no binary named agy in the entire Nixpkgs tree. Adding this alias isn't a custom hack, but rather a requirement for the software to function as intended by its developers.

Given that this is the standard fix recommended by upstream for environments where the link isn't automatically created, I believe it belongs in the package derivation to ensure a working out-of-the-box experience.
