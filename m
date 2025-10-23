From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tuliprox: init at 3.1.7
Date: Thu, 23 Oct 2025 05:09:24 +0000
Message-ID: <453861.rc2453935771@nixpkgs.nixlore.dev>
In-Reply-To: <453861.patch.daaced039005@nixpkgs.nixlore.dev>
References: <453861@nixpkgs.nixlore.dev> <453861.patch.daaced039005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453861#discussion_r2453935771
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tuliprox.nix b/nixos/modules/services/web-apps/tuliprox.nix
> @@ -0,0 +1,252 @@
> [...]
> +    services.tuliprox.apiProxySettings = {
> +      server = lib.mkDefault [
> +        {
> +          name = "default";
> +          protocol = "http";
> +          host = cfg.systemSettings.api.host;
> +          port = cfg.systemSettings.api.port;
> +          timezone = "Europe/Paris";

This seems like a weird default. How about

```suggestion
          timezone = config.time.timeZone or "Etc/UTC";
```
