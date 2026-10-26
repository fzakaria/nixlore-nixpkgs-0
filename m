From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] podman: 5.8.9 -> 6.1.4
Date: Mon, 26 Oct 2026 11:56:11 +0000
Message-ID: <566901.rc4376925569@nixpkgs.nixlore.dev>
In-Reply-To: <566901.patch.cd731290f728@nixpkgs.nixlore.dev>
References: <566901@nixpkgs.nixlore.dev> <566901.patch.cd731290f728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566901#discussion_r4376925569
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
> @@ -209,6 +196,28 @@ in
> [...]
> +      };
> +      interfaces = lib.mkOption {
> +        type = lib.types.listOf lib.types.nonEmptyStr;
> +        default = [ ];
> +        description = ''
> +          List of network interfaces which should have DNS (port 53) traffic allowed.
> +          Auto-named interfaces (`podman0`, `podman1`, ...) are allowed by default.
> +          If you created custom podman networks using a non-default interface name, you should add them here.

```suggestion
          Add custom podman networks with an explicitly set interface name here.
```
