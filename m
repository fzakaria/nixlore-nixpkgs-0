From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] knot-resolver{,-manager}_6: init at 6.0.16 and nixos/knot-resolver: init
Date: Sun, 23 Nov 2025 09:33:07 +0000
Message-ID: <463467.rc2553927487@nixpkgs.nixlore.dev>
In-Reply-To: <463467.patch.fd66108af069@nixpkgs.nixlore.dev>
References: <463467@nixpkgs.nixlore.dev> <463467.patch.fd66108af069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463467#discussion_r2553927487
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/knot-resolver.nix b/nixos/modules/services/networking/knot-resolver.nix
> @@ -0,0 +1,175 @@
> [...]
> +      path = [ (lib.getBin cfg.package) ];
> +      stopIfChanged = false;
> +      reloadTriggers = [
> +        configFile
> +      ];
> +      serviceConfig = {
> +        Type = "notify";
> +        TimeOutStartSec = "600s";

```suggestion
        TimeoutStartSec = "600s";
```
No idea how this typo happened.  In my branch it was OK.
I noticed when diffing the files and systemd also complains.
(I see that I'm not allowed to push into this PR, so just suggesting.)
