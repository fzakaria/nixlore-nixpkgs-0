From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shairport-sync: use new names of pipewire and pulseaudio backends
Date: Fri, 06 Mar 2026 14:51:04 +0000
Message-ID: <497238.rc2896196571@nixpkgs.nixlore.dev>
In-Reply-To: <497238.patch.33b4d77b8527@nixpkgs.nixlore.dev>
References: <497238@nixpkgs.nixlore.dev> <497238.patch.33b4d77b8527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497238#discussion_r2896196571
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/shairport-sync.nix b/nixos/modules/services/networking/shairport-sync.nix
> @@ -112,13 +112,23 @@ in
> [...]
>    config = mkIf config.services.shairport-sync.enable {
> +    assertions = [
> +      {
> +        assertion = config.services.shairport-sync.settings.general.output_backend != "pw";
> +        message = "shairport-sync 5.0 renamed the pipewire backend from 'pw' to 'pipewire'";
> +      }
> +      {
> +        assertion = config.services.shairport-sync.settings.general.output_backend != "pa";

```suggestion
        assertion = config.services.shairport-sync.settings.general.output_backend or null != "pa";
```
