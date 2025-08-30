From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/memos: init module
Date: Sat, 30 Aug 2025 09:33:10 +0000
Message-ID: <426687.rc2311879025@nixpkgs.nixlore.dev>
In-Reply-To: <426687.patch.ad0a9957f583@nixpkgs.nixlore.dev>
References: <426687@nixpkgs.nixlore.dev> <426687.patch.ad0a9957f583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426687#discussion_r2311879025
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/memos.nix b/nixos/modules/services/misc/memos.nix
> @@ -0,0 +1,192 @@
> [...]
> +}:
> +let
> +  cfg = config.services.memos;
> +in
> +{
> +  options.services.memos = {
> +    enable = lib.mkEnableOption "Memos note-taking";
> +    package = lib.mkPackageOption pkgs "memos" { };

Tip: **if** you want "Memos" capitalised to match your `enable` option's description, you can do:

```suggestion
    package = lib.mkPackageOption pkgs "Memos" {
      default = "memos";
    };
```
