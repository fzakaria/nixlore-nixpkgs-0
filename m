From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: init module
Date: Mon, 21 Jul 2025 03:51:58 +0000
Message-ID: <426875.rc2218134072@nixpkgs.nixlore.dev>
In-Reply-To: <426875.r3036398967@nixpkgs.nixlore.dev>
References: <426875@nixpkgs.nixlore.dev> <426875.r3036398967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426875#discussion_r2218134072
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,924 @@
> [...]
> +  localParsersS01ParseDir = "${parsersDir}/s01-parse/";
> +  localParsersS02EnrichDir = "${parsersDir}/s02-enrich/";
> +  localContextsDir = "${confDir}/contexts/";
> +
> +in
> +{
> +
> +  options.services.crowdsec = with lib; {

`with` is generally discouraged unless _everything_ inside would be from that scope, usually only lists.
e.g. `buildInputs = with pkgs; [` is fine; `meta = with lib; {` is less preferred
```suggestion
  options.services.crowdsec = {
```
