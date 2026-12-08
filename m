From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add option to use generic terminal name in nautilus-open-any-terminal
Date: Tue, 08 Dec 2026 22:07:41 +0000
Message-ID: <581198.rc4848451592@nixpkgs.nixlore.dev>
In-Reply-To: <581198.patch.181fec67cdf8@nixpkgs.nixlore.dev>
References: <581198@nixpkgs.nixlore.dev> <581198.patch.181fec67cdf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581198#discussion_r4848451592
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nautilus-open-any-terminal.nix b/nixos/modules/programs/nautilus-open-any-terminal.nix
> @@ -36,11 +42,16 @@ in
> [...]
> -    programs.dconf = lib.optionalAttrs (cfg.terminal != null) {
> +    programs.dconf = lib.optionalAttrs (cfg.terminal != null || cfg.useGenericTerminalName) {
>        enable = true;
>        profiles.user.databases = [
>          {
> -          settings."com/github/stunkymonkey/nautilus-open-any-terminal".terminal = cfg.terminal;
> +          settings."com/github/stunkymonkey/nautilus-open-any-terminal" = (lib.optionalAttrs (cfg.terminal != null) {
> +              terminal = cfg.terminal;

```suggestion
              inherit (cfg) terminal;
```
