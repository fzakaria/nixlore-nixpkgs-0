From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchpatch: support `hunks` option
Date: Mon, 13 Oct 2025 06:31:17 +0000
Message-ID: <450207.rc2425325989@nixpkgs.nixlore.dev>
In-Reply-To: <450207.patch.03ff9b06537b@nixpkgs.nixlore.dev>
References: <450207@nixpkgs.nixlore.dev> <450207.patch.03ff9b06537b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450207#discussion_r2425325989
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpatch/tests.nix b/pkgs/build-support/fetchpatch/tests.nix
> @@ -24,18 +24,34 @@ in
>          "sha256-KlmIbixcds6GyKYt1fx5BxDIrU7msrgDdYo9Va/KJR4=";
>    };
>  
> +  hunks = testers.invalidateFetcherByDrvHash fetchpatch {
> +    url = "https://github.com/openssh/openssh-portable/commit/35d5917652106aede47621bb3f64044604164043.patch";
> +    stripLen = 1;
> +    hunks = [

One "gotcha" with the hunks option is that it picks these for every file being patched. So if the patch touches multiple files it'll pick those numbered hunks from every file. This is a single file patch, though.
