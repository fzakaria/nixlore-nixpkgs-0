From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/traefik: refactor, add `plugins` option, add documentation
Date: Tue, 26 Aug 2025 16:30:30 +0000
Message-ID: <437073.rc2301535382@nixpkgs.nixlore.dev>
In-Reply-To: <437073.rc2301524182@nixpkgs.nixlore.dev>
References: <437073@nixpkgs.nixlore.dev> <437073.rc2301524182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437073#discussion_r2301535382
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchtraefikplugin/default.nix b/pkgs/build-support/fetchtraefikplugin/default.nix
> @@ -0,0 +1,59 @@
> +{
> +  lib,
> +  fetchzip,
> +  traefik,
> +}:
> +
> +lib.extendMkDerivation {

currently this is what i am using 
```
{
  lib,
  fetchFromGitHub,
}:

lib.makeOverridable (
  {
    plugin,
    owner,
    repo,
    provider ? "github.com", # Most Traefik plugins are developed in GitHub repositories.

    version,
    hash,

    pname ? plugin,
    name ? "${pname}-${version}",
    meta ? { },
  }:
  let
    moduleName = lib.concatStringsSep "/" [
      provider
      owner
      plugin
    ];
  in
  fetchFromGitHub {
    inherit
      hash
      meta
      name
      owner
      repo
      ;
    postFetch = ''
      export tmpdir=$(mktemp -d)
      mv $out/* $out/.* "$tmpdir"
      mkdir -p "$out/src/${moduleName}"
      mv $tmpdir/* $tmpdir/.* "$out/src/${moduleName}"
    '';
    tag = "v${version}";
    passthru = {
      inherit
        moduleName
        plugin
        provider
        owner
        ;
    };
  }
)
```
and 
```
{
  lib,
  fetchTraefikPlugin,
}:

fetchTraefikPlugin {
  plugin = "badger";
  owner = "fosrl";
  repo = "badger";
  version = "1.2.0";
  hash = "sha256-j6XCWW0Z9ZWoE2CQP4oNoJ/V7jgizwsY629ZiyMxhfY=";

  meta = {
    description = "Traefik plugin that handles authentication for Pangolin resources";
    homepage = "https://plugins.traefik.io/plugins/676da7c6eaa878daeef9c7e9/fossorial-badger";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [
      jackr
      sigmasquadron
    ];
  };
}
```
