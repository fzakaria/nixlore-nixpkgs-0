From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] budget-tracker-tui: add sqlite to inputs
Date: Mon, 09 Nov 2026 15:42:01 +0000
Message-ID: <585498.rc4514648589@nixpkgs.nixlore.dev>
In-Reply-To: <585498.patch.793cf0a8d4fa@nixpkgs.nixlore.dev>
References: <585498@nixpkgs.nixlore.dev> <585498.patch.793cf0a8d4fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585498#discussion_r4514648589
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/budget-tracker-tui/package.nix b/pkgs/by-name/bu/budget-tracker-tui/package.nix
> @@ -18,6 +19,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    };
>    cargoHash = "sha256-zWL9LH83iz/bgodo19Pfitiuqj5Q5M93AgMOFwRErxk=";
>  
> +  buildInputs = [
> +    (lib.getDev sqlite)

Shouldn't need `getDev`, and you should give it pkg-config in nativebuildinputs as without it is fragile and relies upon some internal machinery. I'm actually surprised it works without pkg-config.
