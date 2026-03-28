From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcporter: init at 0.7.3
Date: Sat, 28 Mar 2026 14:06:04 +0000
Message-ID: <504356.rc3004867980@nixpkgs.nixlore.dev>
In-Reply-To: <504356.patch.0af61b229538@nixpkgs.nixlore.dev>
References: <504356@nixpkgs.nixlore.dev> <504356.patch.0af61b229538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504356#discussion_r3004867980
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcporter/package.nix b/pkgs/by-name/mc/mcporter/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "mcporter";
> +  version = "0.7.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "steipete";
> +    repo = "mcporter";
> +    tag = "v${finalAttrs.version}";

I would suggest using simply `rec { ... }` rather than fix-point recursion:
since `src` and `pnpmDeps` both contain a `hash` attribute, overriding the `version` will not work anyhow.

I don't feel very strongly about that though.
