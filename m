From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rea: init at 6.5.0
Date: Sat, 17 Oct 2026 17:27:58 +0000
Message-ID: <574658.rc4303726495@nixpkgs.nixlore.dev>
In-Reply-To: <574658.patch.1705388b713c@nixpkgs.nixlore.dev>
References: <574658@nixpkgs.nixlore.dev> <574658.patch.1705388b713c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574658#discussion_r4303726495
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rea/package.nix b/pkgs/by-name/re/rea/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +      name = "rea-agents-${version}-package-lock.json";
> +      url = "https://raw.githubusercontent.com/morluto/rea/rea-agents-${version}/package-lock.json";
> +      hash = lockfileHash;
> +    };
> +  in
> +  {
> +    pname = "rea";
> +    inherit version;

The header can collapse, with the imports the other changes need: `version` stays a plain attribute (it still feeds the tag and `changelog`), `srcHash` is inlined into the `src` below, and `lockfileHash`, `lockfile`, and the `postPatch` copy drop out because the release tag ships `package-lock.json`.

```suggestion
{
  lib,
  stdenv,
  buildNpmPackage,
  fetchFromGitHub,
  installAgentSkills,
  installShellFiles,
  makeWrapper,
  nix-update-script,
  nodejs_24,
  procps,
  versionCheckHook,
}:

buildNpmPackage (finalAttrs: {
  pname = "rea";
  version = "6.5.0";
```
