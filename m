From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmd-server: 1.13.0 -> 1.14.1
Date: Sun, 29 Mar 2026 12:15:53 +0000
Message-ID: <502650.rc3006137738@nixpkgs.nixlore.dev>
In-Reply-To: <502650.rc2980255655@nixpkgs.nixlore.dev>
References: <502650@nixpkgs.nixlore.dev> <502650.rc2980255655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502650#discussion_r3006137738
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fm/fmd-server/package.nix b/pkgs/by-name/fm/fmd-server/package.nix
> @@ -2,37 +2,93 @@
> [...]
> +
> +    pnpmDeps = fetchPnpmDeps {
> +      inherit (ui) pname;
> +      inherit pnpm;
> +      sourceRoot = "${finalAttrs.src.name}/${ui.pnpmRoot}";
> +      fetcherVersion = 3;
> +      hash = "sha256-fgqNaFQ4+uJxXzDJJq+D0+EFaLaYR+WUzi5kGq5ezjs=";
> +    };

> Is there a particular reason why it is a good practice to aim at smaller diffs?

Good question. Actually, the smaller diffs is the weakest argument to do that. The stronger argument is the following: Sometimes (I've seen it in the past), a package's version and hash are updated but `pnpmDeps`' hash is not updated, and it is harder to spot this because the `pnpmDeps` attribute is written below, and the diff won't show it.
