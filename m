From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbit-manage: init module
Date: Mon, 27 Jul 2026 16:07:14 +0000
Message-ID: <495731.rc3658891242@nixpkgs.nixlore.dev>
In-Reply-To: <495731.patch.f3d6ad49a2fc@nixpkgs.nixlore.dev>
References: <495731@nixpkgs.nixlore.dev> <495731.patch.f3d6ad49a2fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495731#discussion_r3658891242
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbit-manage.nix b/nixos/modules/services/torrent/qbit-manage.nix
> @@ -0,0 +1,439 @@
> [...]
> +              flags = [
> +                "--config-dir %S/qbit-manage"
> +              ]
> +              ++ webServerFlags
> +              ++ commandFlags
> +              ++ cfg.extraArgs;
> +            in
> +            "${lib.getExe cfg.package} ${lib.concatStringsSep " " flags}";

```suggestion
            "${getExe cfg.package} ${concatStringsSep " " flags}";
```
