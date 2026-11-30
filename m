From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chrony: fix restoring system clock from RTC
Date: Mon, 30 Nov 2026 06:08:43 +0000
Message-ID: <586701.rc4735543274@nixpkgs.nixlore.dev>
In-Reply-To: <586701.rc4539305615@nixpkgs.nixlore.dev>
References: <586701@nixpkgs.nixlore.dev> <586701.rc4539305615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586701#discussion_r4735543274
X-GitHub-Login: savyajha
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

I've tested this in the past on my router. Yes, `-s` works without trimming. `chronyd` reads `/dev/rtc` directly whether or not `rtcfile` is set.
