From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchPnpmDeps: to extendMkDerivation, structuredAttrs, pname & version
Date: Fri, 06 Feb 2026 18:45:53 +0000
Message-ID: <487443.rc2775531665@nixpkgs.nixlore.dev>
In-Reply-To: <487443.patch.3ef8ffd88b6d@nixpkgs.nixlore.dev>
References: <487443@nixpkgs.nixlore.dev> <487443.patch.3ef8ffd88b6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487443#discussion_r2775531665
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umami/package.nix b/pkgs/by-name/um/umami/package.nix
> @@ -65,7 +65,7 @@ let
>        tag = version;
>        hash = "sha256-lFPAu296cQMDnEcLTReSHuLuOz13kd7n0GV+ifcX+lQ=";
>      };
> -    pnpmDeps = old.pnpmDeps.override {
> +    pnpmDeps = old.pnpmDeps.overrideAttrs {

Umami changes are fine by me.

However, I'm a bit scared of the impact this might have in people's setups if they could be overriding pnpmDeps like I'm doing here.

What are the benefits of using `extendMkDerivation` instead of `makeOverridable`?
