From: "dmitriiStepanidenko" <dmitriiStepanidenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surrealist: 3.2.4 -> 3.6.1
Date: Sat, 25 Oct 2025 05:15:57 +0000
Message-ID: <439262.rc2462571562@nixpkgs.nixlore.dev>
In-Reply-To: <439262.rc2462327859@nixpkgs.nixlore.dev>
References: <439262@nixpkgs.nixlore.dev> <439262.rc2462327859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439262#discussion_r2462571562
X-GitHub-Login: dmitriiStepanidenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surrealist/package.nix b/pkgs/by-name/su/surrealist/package.nix
> @@ -116,12 +150,29 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    meta = with lib; {
>      description = "Visual management of your SurrealDB database";
>      homepage = "https://surrealdb.com/surrealist";
>      license = licenses.mit;
>      mainProgram = "surrealist";
>      maintainers = with maintainers; [ frankp ];
>      platforms = platforms.linux;
> +    badPlatforms = platforms.darwin;

~~Don't understand. What do you mean by that? Darwin is [in platforms](https://github.com/NixOS/nixpkgs/blob/master/lib/systems/doubles.nix) and nix doesn't give any errors, so from a language standpoint this is correct. Or am I misunderstanding something?~~

Darwin indeed [not in isLinux](https://github.com/NixOS/nixpkgs/blob/c2bfa2b7fc4bb4460a040455c5bf6ea1947871fc/lib/systems/inspect.nix#L320)

Thanks for the help with darwin! I don't have a mac, obviously, so if I can't port it without too much effort, then I prefer to leave it as it is and let someone else deal with it. Doing it without testing on an actual platform is another level of difficulty in my opinion...
