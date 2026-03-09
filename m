From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Mon, 09 Mar 2026 08:21:41 +0000
Message-ID: <478109.rc2903910770@nixpkgs.nixlore.dev>
In-Reply-To: <478109.patch.8615a25cbece@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.patch.8615a25cbece@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2903910770
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/network.nix b/nixos/lib/testing/network.nix
> @@ -64,29 +64,42 @@ let
> [...]
> +              hostnames =
> +                optionalString (
> +                  remoteConfig.networking.domain != null
> +                ) "${remoteConfig.networking.hostName}.${remoteConfig.networking.domain} "
> +                + "${remoteConfig.networking.hostName}\n";
> +            in
> +            builtins.concatStringsSep "" (map (ip: "${ip} ${hostnames}") sharedIps)
> +          ) testModuleArgs.config.allMachines;

If two nodes/containers share N VLANs, you'll get `2*n` entries in /etc/hosts now. Does anybody know if that has side-effects? Not aware of any, just curious.

That being said @tfc @kmein unless you already did it, we should re-run a bunch of tests in here before merging like you did with my larger test-driver PRs in the past. I think this change makes sense, but at the same time, I wouldn't be surprised if some tests implicitly depend on this.
