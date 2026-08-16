From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/papra: Improve module definition; Harden systemd service
Date: Sun, 16 Aug 2026 02:02:47 +0000
Message-ID: <550771.rc3790727051@nixpkgs.nixlore.dev>
In-Reply-To: <550771.rc3790029396@nixpkgs.nixlore.dev>
References: <550771@nixpkgs.nixlore.dev> <550771.rc3790029396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550771#discussion_r3790727051
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/papra.nix b/nixos/modules/services/web-apps/papra.nix
> @@ -16,6 +16,14 @@ let
>    };
>  in
>  {
> +  imports = [

I only knew about `mkRemovedOptionModule` and `mkRenamedOptionModule`, and since the type has changed, I thought `mkRenamedOptionModule` wouldn't work.

I went digging and found `mkChangedOptionModule` which seems like a perfect fit for this case!
Tested it locally:
```
evaluation warning: The option `services.papra.environmentFile' defined in `/nix/store/n3v1pmw81mvlnfh29b7ir3knfab22z9d-source/machines/geekomA5/modules/system/services/papra/papra.nix' has been changed to `services.papra.environmentFiles' that has a different type. Please read `services.papra.environmentFiles' documentation and update your configuration accordingly.

```
