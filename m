From: "nukdokplex" <nukdokplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/greetd: avoid systemd boot messages interrupt greetd
Date: Fri, 15 Aug 2025 16:06:31 +0000
Message-ID: <433962.rc2279388019@nixpkgs.nixlore.dev>
In-Reply-To: <433962.patch.1ee66ce836d4@nixpkgs.nixlore.dev>
References: <433962@nixpkgs.nixlore.dev> <433962.patch.1ee66ce836d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433962#discussion_r2279388019
X-GitHub-Login: nukdokplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/greetd.nix b/nixos/modules/services/display-managers/greetd.nix
> @@ -108,6 +118,17 @@ in
> [...]
> +        StandardError = lib.mkIf cfg.isTUI "journal";
> +
> +        # Without these bootlogs will spam on screen
> +        TTYPath = "/dev/tty1";
> +        TTYReset = true;
> +        TTYVHangup = true;
> +        TTYVTDisallocate = true;
>        };

```suggestion
      } // (lib.optionalAttrs cfg.isTUI {
        StandardInput = "tty";
        StandardOutput = "tty";
        # Without this errors will spam on screen
        StandardError = "journal";

        # Without these bootlogs will spam on screen
        TTYPath = "/dev/tty1";
        TTYReset = true;
        TTYVHangup = true;
        TTYVTDisallocate = true;
      });
```

I think it would be better not to touch service for graphical greeters at all.
