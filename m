From: "okwilkins" <okwilkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prime-agent: init at 0.9.8
Date: Sun, 27 Sep 2026 16:31:39 +0000
Message-ID: <550774.rc4116086342@nixpkgs.nixlore.dev>
In-Reply-To: <550774.rc4115921655@nixpkgs.nixlore.dev>
References: <550774@nixpkgs.nixlore.dev> <550774.rc4115921655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550774#discussion_r4116086342
X-GitHub-Login: okwilkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prime-agent/package.nix b/pkgs/by-name/pr/prime-agent/package.nix
> @@ -0,0 +1,152 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "PrimeIntellect-ai";
> +    repo = "prime-agent";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-++S2VAOM9c70lunDNbJqExbXr46ufxlQCtX5UXNrmDI=";
> +    # The upstream lockfile omits registry metadata for workspace dependencies.
> +    postFetch = "${lib.getExe npm-lockfile-fix} $out/package-lock.json";

Yes. `postFetch` runs inside the fixed-output derivation, so hash covers the fixed lockfile. If `npm-lockfile-fix` ever produced different bytes there would be a hash mismatch. If this is what you are worried about?
