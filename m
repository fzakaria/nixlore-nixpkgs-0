From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/environment.pointerCursor: init module
Date: Sun, 12 Apr 2026 22:34:39 +0000
Message-ID: <496672.rc3070271093@nixpkgs.nixlore.dev>
In-Reply-To: <496672.rc3070224119@nixpkgs.nixlore.dev>
References: <496672@nixpkgs.nixlore.dev> <496672.rc3070224119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496672#discussion_r3070271093
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-cursor.nix b/nixos/modules/config/system-cursor.nix
> @@ -0,0 +1,150 @@
> [...]
> +    };
> +
> +    gdm.enable = mkEnableOption "GDM config generation for {option}`environment.pointerCursor`" // {
> +      default = true;
> +    };
> +
> +    sddm.enable = mkEnableOption "SDDM config generation for {option}`environment.pointerCursor`" // {
> +      default = true;

Hmmm, I think it's probably fine to just use a single attribute level, since there aren't too many places where cursors can be configured anyways.

But if you have a strong reason otherwise, I can change it.
