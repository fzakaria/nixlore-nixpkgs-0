From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: change imageFile option type
Date: Fri, 05 Dec 2025 18:51:59 +0000
Message-ID: <467928.rc2593648323@nixpkgs.nixlore.dev>
In-Reply-To: <467928.rc2592576279@nixpkgs.nixlore.dev>
References: <467928@nixpkgs.nixlore.dev> <467928.rc2592576279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467928#discussion_r2593648323
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
> @@ -30,7 +30,7 @@ let
>          };
>  
>          imageFile = mkOption {
> -          type = with types; nullOr package;
> +          type = with types; nullOr pathInStore;

While I wouldn't call it "desired", I don't personally find this distressing. It's also not an issue introduced by this PR, as the previous type also allows for contextless strings:

```
nix-repl> lib.types.pathInStore.check "/nix/store/aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa-yooo"
true
```
