From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-surgeon: init at 0.1.17
Date: Sat, 13 Jun 2026 12:39:07 +0000
Message-ID: <528046.rc3407963379@nixpkgs.nixlore.dev>
In-Reply-To: <528046.patch.2df07b04e8a5@nixpkgs.nixlore.dev>
References: <528046@nixpkgs.nixlore.dev> <528046.patch.2df07b04e8a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528046#discussion_r3407963379
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-surgeon/package.nix b/pkgs/by-name/gi/git-surgeon/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  writableTmpDirAsHomeHook,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "git-surgeon";
> +  version = "0.1.17";
> +
> +  __structuredAttrs = true;

Should also set `strictDeps = true;` I think due to new CI rules (if you used `nix-init`, that's something they haven't shipped yet for some reason)
