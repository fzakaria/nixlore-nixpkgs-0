From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mihomo: add `bindPrivilegedPorts` option
Date: Sun, 06 Dec 2026 14:01:30 +0000
Message-ID: <580494.rc4817093376@nixpkgs.nixlore.dev>
In-Reply-To: <580494.patch.4535196ba6a0@nixpkgs.nixlore.dev>
References: <580494@nixpkgs.nixlore.dev> <580494.patch.4535196ba6a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580494#discussion_r4817093376
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mihomo.nix b/nixos/modules/services/networking/mihomo.nix
> @@ -64,6 +65,10 @@ in
>      processesInfo = lib.mkEnableOption ''
>        necessary capabilities for rules about process information such as `process-name`
>      '';
> +
> +    bindPrivilegedPorts = lib.mkEnableOption ''
> +      capability (`CAP_NET_BIND_SERVICE`) for Mihomo to bind to privileged ports (such as port 53)

```suggestion
      capability (`CAP_NET_BIND_SERVICE`) for Mihomo to bind to privileged ports (such as port 53)
      
      Note that this disables the `PrivateUsers` hardening option. You still need to
      configure the privileged port in Mihomo's configuration.
```
