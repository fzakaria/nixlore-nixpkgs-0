From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coredns: fix externalPlugins by 'go mod vendor' after 'go generate'
Date: Mon, 26 Jan 2026 16:24:13 +0000
Message-ID: <483923.rc2728298181@nixpkgs.nixlore.dev>
In-Reply-To: <483923.patch.cf5a2b6456f2@nixpkgs.nixlore.dev>
References: <483923@nixpkgs.nixlore.dev> <483923.patch.cf5a2b6456f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483923#discussion_r2728298181
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/coredns.nix b/nixos/tests/coredns.nix
> @@ -0,0 +1,42 @@
> [...]
> +              }
> +        '';
> +        package = pkgs.coredns.override {
> +          externalPlugins = [
> +            {
> +              name = "ipecho";
> +              repo = "github.com/Eun/coredns-ipecho";
> +              version = "master";

Please pin a release or commit as otherwise the vendorHash will get out of date over time.
