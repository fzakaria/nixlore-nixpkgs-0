From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/memos: init module
Date: Sat, 30 Aug 2025 09:04:20 +0000
Message-ID: <426687.rc2311871202@nixpkgs.nixlore.dev>
In-Reply-To: <426687.patch.ad0a9957f583@nixpkgs.nixlore.dev>
References: <426687@nixpkgs.nixlore.dev> <426687.patch.ad0a9957f583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426687#discussion_r2311871202
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/memos.nix b/nixos/modules/services/misc/memos.nix
> @@ -0,0 +1,192 @@
> [...]
> +  cfg = config.services.memos;
> +in
> +{
> +  options.services.memos = {
> +    enable = lib.mkEnableOption "Memos note-taking";
> +    package = lib.mkPackageOption pkgs "memos" { };
> +
> +    openFirewall = lib.mkEnableOption "opening the ports in the firewall";

IIUC, it is common for firewall ports to be configured by default, at least where doing so is likely to be what most users want. However, `mkEnableOption` sets `default = false`.

**If you want** it on-by-default, you could either:


```suggestion
    openFirewall = lib.mkEnableOption "opening the ports in the firewall" // {
      default = true;
      example = false;
    };
```

Or:

```suggestion
    openFirewall = lib.mkOption {
      type = lib.types.bool;
      description = "Whether to enable opening the ports in the firewall.";
      default = true;
      example = false;
    };
```
