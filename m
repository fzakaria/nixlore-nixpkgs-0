From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbit-manage: init module
Date: Mon, 27 Jul 2026 16:06:41 +0000
Message-ID: <495731.rc3658886703@nixpkgs.nixlore.dev>
In-Reply-To: <495731.patch.f3d6ad49a2fc@nixpkgs.nixlore.dev>
References: <495731@nixpkgs.nixlore.dev> <495731.patch.f3d6ad49a2fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495731#discussion_r3658886703
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbit-manage.nix b/nixos/modules/services/torrent/qbit-manage.nix
> @@ -0,0 +1,439 @@
> [...]
> +
> +                user = mkOption {
> +                  type = nullOr str;
> +                  description = "The user name of your qBittorrent webUI.";
> +                };
> +
> +                pass = mkOption {
> +                  type = nullOr (addCheck str (p: strings.hasPrefix "!ENV " p));

```suggestion
                  type = nullOr (addCheck str (p: hasPrefix "!ENV " p));
```
