From: "tbracquart" <tbracquart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeconnect: add openFirewall option
Date: Mon, 20 Jul 2026 08:07:00 +0000
Message-ID: <543442.rc3612803485@nixpkgs.nixlore.dev>
In-Reply-To: <543442.rc3611390622@nixpkgs.nixlore.dev>
References: <543442@nixpkgs.nixlore.dev> <543442.rc3611390622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543442#discussion_r3612803485
X-GitHub-Login: tbracquart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/kdeconnect.nix b/nixos/modules/programs/kdeconnect.nix
> @@ -19,23 +20,35 @@
>        nullable = true;
>        example = "gnomeExtensions.gsconnect";
>      };
> +    openFirewall = lib.mkOption {
> +      type = lib.types.bool;
> +      default = true;

Thanks for the suggestion, applied! I tested it in three scenarios
(enable=true alone, enable=false alone, and enable=false with
openFirewall=true explicitly) to make sure both the new default
behavior and the original use case still work as expected.
