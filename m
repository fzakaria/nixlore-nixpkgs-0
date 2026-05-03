From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: migrate lovelace config to dashboards format
Date: Sun, 03 May 2026 19:51:41 +0000
Message-ID: <490587.rc3178670451@nixpkgs.nixlore.dev>
In-Reply-To: <490587.patch.8bd5215cad55@nixpkgs.nixlore.dev>
References: <490587@nixpkgs.nixlore.dev> <490587.patch.8bd5215cad55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490587#discussion_r3178670451
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -609,6 +652,19 @@ in
>    };
>  
>    config = mkIf cfg.enable {
> +    warnings = optionals (cfg.config != null && cfg.config ? lovelace && cfg.config.lovelace ? mode) [

```suggestion
    warnings = optionals (cfg.config ? lovelace.mode) [
```
`null ? lovelace.mode` evaluates to `false`
