From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] idris2: Move to by-name, clean-up, add `withPackages` helper, make unwrapped compiler
Date: Mon, 22 Sep 2025 15:25:10 +0000
Message-ID: <445120.rc2368994902@nixpkgs.nixlore.dev>
In-Reply-To: <445120.rc2368445397@nixpkgs.nixlore.dev>
References: <445120@nixpkgs.nixlore.dev> <445120.rc2368445397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445120#discussion_r2368994902
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/id/idris2/unwrapped.nix b/pkgs/by-name/id/idris2/unwrapped.nix
> @@ -0,0 +1,140 @@
> [...]
> +
> +  postPatch = ''
> +    shopt -s globstar
> +
> +    # Patch all occurences of the support lib with an absolute path so it
> +    # works without wrapping.
> +    substituteInPlace **/*.idr \
> +      --replace-quiet "libidris2_support" "${libidris2_support}/lib/libidris2_support.so"

Because there are files that match that glob (all *.idr files that are in the repo) that do not contain the string "libidris2_support"

Good point about Darwin, I'll fix that.
