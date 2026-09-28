From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuios: 0.7.0 -> 0.8.1
Date: Mon, 28 Sep 2026 15:27:44 +0000
Message-ID: <567868.rc4123990024@nixpkgs.nixlore.dev>
In-Reply-To: <567868.patch.4d5448ee01f4@nixpkgs.nixlore.dev>
References: <567868@nixpkgs.nixlore.dev> <567868.patch.4d5448ee01f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567868#discussion_r4123990024
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuios/package.nix b/pkgs/by-name/tu/tuios/package.nix
> @@ -30,12 +30,25 @@ buildGoModule (finalAttrs: {
> [...]
>  
> +  checkFlags =
> +    let
> +      skippedTests = [
> +        "TestCheckTransferShapeRefusesWhatBundleWorktreeCannotSend" # needs a repo
> +      ];
> +    in
> +    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];

I tried building the package with `gitMinimal` in `nativeCheckInputs` without this test skipped, and it seems to work. Perhaps, can you try that?
