From: "polyfloyd" <polyfloyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mockoon: 9.6.1 -> 9.11.0
Date: Tue, 08 Dec 2026 20:13:38 +0000
Message-ID: <598877.rc4847059854@nixpkgs.nixlore.dev>
In-Reply-To: <598877.rc4846973855@nixpkgs.nixlore.dev>
References: <598877@nixpkgs.nixlore.dev> <598877.rc4846973855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598877#discussion_r4847059854
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mockoon/package.nix b/pkgs/by-name/mo/mockoon/package.nix
> @@ -2,24 +2,32 @@
> [...]
>  
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [
> +      "--version-regex"
> +      "^v([0-9.]+)$"
> +    ];
> +  };
> +

Mockoon has tags for `libs-` and `web-`. See: https://github.com/mockoon/mockoon/tags
They do seem to point to the same commit per version, but since they do it it may very well diverge at some point. I am not entirely sure how the update script picks the tag to use so better explicitly filter what we actually prefer
