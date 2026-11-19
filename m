From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netdata: upstream allignment and add pkg to path
Date: Thu, 19 Nov 2026 16:52:05 +0000
Message-ID: <507414.rc4632090492@nixpkgs.nixlore.dev>
In-Reply-To: <507414.patch.f1751e68bf34@nixpkgs.nixlore.dev>
References: <507414@nixpkgs.nixlore.dev> <507414.patch.f1751e68bf34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507414#discussion_r4632090492
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -397,25 +417,23 @@ in
>          PrivateTmp = true;
>          ProtectControlGroups = true;
>          PrivateMounts = true;
> +        ReadWriteDirectories = lib.optional config.services.postfix.enable [

```suggestion
        ReadWriteDirectories = lib.optionals config.services.postfix.enable [
```
