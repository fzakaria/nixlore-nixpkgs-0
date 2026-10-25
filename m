From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immich-public-proxy: 3.4.0 -> 4.1.2
Date: Sun, 25 Oct 2026 23:54:00 +0000
Message-ID: <579003.rc4373003407@nixpkgs.nixlore.dev>
In-Reply-To: <579003.patch.43cec18649a3@nixpkgs.nixlore.dev>
References: <579003@nixpkgs.nixlore.dev> <579003.patch.43cec18649a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579003#discussion_r4373003407
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich-public-proxy.nix b/nixos/modules/services/web-apps/immich-public-proxy.nix
> @@ -91,7 +114,24 @@ in
> [...]
> +      description = "Immich public proxy upload service for letting visitors add photos to shared links";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      environment = config.systemd.services.immich-public-proxy.environment // {
> +        IPP_PORT = toString cfg.upload.port;
> +      };
> +      # Same hardening as the proxy itself
> +      serviceConfig = config.systemd.services.immich-public-proxy.serviceConfig // {

non-blocking: sharing the same config is good, but IMO we should factor them out into a common attrset like so:

```nix
let
  sharedEnvironment = {
    ...
  };
  sharedServiceConfig = {
    ...
  };
in
{
...
  environment = sharedEnvironment // {
    IPP_PORT = ...
  };
  serviceConfig = sharedServiceConfig // {
    ExecStart = ...
  };
...
```

to minimize surprise about which values each unit inherits.
