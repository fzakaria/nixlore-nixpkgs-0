From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chrony: fix restoring system clock from RTC
Date: Wed, 11 Nov 2026 14:46:24 +0000
Message-ID: <586701.rc4539305615@nixpkgs.nixlore.dev>
In-Reply-To: <586701.patch.7a2832615c28@nixpkgs.nixlore.dev>
References: <586701@nixpkgs.nixlore.dev> <586701.patch.7a2832615c28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586701#discussion_r4539305615
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntp/chrony.nix b/nixos/modules/services/networking/ntp/chrony.nix
> @@ -47,6 +50,10 @@ let
>      "chrony"
>      "-f"
>      "${configFile}"
> +    # Set the system clock on startup from RTC or driftfile.
> +    "-s"

Just checking, does it work also when `enableRTCTrimming` is off?
