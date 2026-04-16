From: "caverav" <caverav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gemini-cli: 0.37.2 -> 0.38.1; gemini-cli-bin: 0.37.0 -> 0.38.1
Date: Thu, 16 Apr 2026 14:55:00 +0000
Message-ID: <510608.rc3094146902@nixpkgs.nixlore.dev>
In-Reply-To: <510608.patch.902290497e3f@nixpkgs.nixlore.dev>
References: <510608@nixpkgs.nixlore.dev> <510608.patch.902290497e3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510608#discussion_r3094146902
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
> @@ -15,23 +16,24 @@
> [...]
> -  npmDepsHash = "sha256-Hxxi2eKDLXucZLhUswcQ3kVEKoRNbs81m6IFr+CYxzs=";
> +  npmDepsHash = "sha256-T3fxNFvkLR7f49GQjzzTnl3VM+VUUgJfFF5d2GGe7L4=";
>  
>    dontPatchElf = stdenv.isDarwin;
>  
>    nativeBuildInputs = [
>      jq
> +    gitMinimal

Looks like gitMinimal might not be needed here, preConfigure already pre-generates git-commit.ts with finalAttrs.src.rev, so git is never actually called during the build. Is there a reason to adding it?
