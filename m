From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/memos: init module
Date: Sat, 30 Aug 2025 09:08:06 +0000
Message-ID: <426687.rc2311872198@nixpkgs.nixlore.dev>
In-Reply-To: <426687.patch.ad0a9957f583@nixpkgs.nixlore.dev>
References: <426687@nixpkgs.nixlore.dev> <426687.patch.ad0a9957f583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426687#discussion_r2311872198
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/memos.nix b/nixos/modules/services/misc/memos.nix
> @@ -0,0 +1,192 @@
> [...]
> +    enable = lib.mkEnableOption "Memos note-taking";
> +    package = lib.mkPackageOption pkgs "memos" { };
> +
> +    openFirewall = lib.mkEnableOption "opening the ports in the firewall";
> +
> +    user = lib.mkOption {
> +      type = lib.types.str;
> +      description = "The user to run memos as";

Grammar nit: option descriptions should have proper punctuation.

```suggestion
      description = "The user to run memos as.";
```


I won't comment on all cases, to avoid spam. But all option descriptions should have proper grammar and punctuation where possible.

Note: this doesn't apply when using `mkEnableOption`, as it adds its own `"."`.

This also doesn't apply to custom `type` descriptions, although you aren't defining any of those.
