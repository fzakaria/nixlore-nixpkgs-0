From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] en-croissant: 0.11.1 -> 0.12.2
Date: Sun, 25 Jan 2026 11:38:47 +0000
Message-ID: <483350.rc2725421599@nixpkgs.nixlore.dev>
In-Reply-To: <483350.rc2725391412@nixpkgs.nixlore.dev>
References: <483350@nixpkgs.nixlore.dev> <483350.rc2725391412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483350#discussion_r2725421599
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/en-croissant/package.nix b/pkgs/by-name/en/en-croissant/package.nix
> @@ -4,66 +4,80 @@
> [...]
> -    libsoup_2_4
> -    # webkitgtk_4_0
> +    webkitgtk_4_1
>      gst_all_1.gstreamer
>      gst_all_1.gst-plugins-base
> -    gst_all_1.gst-plugins-bad
>      gst_all_1.gst-plugins-good
> +    gst_all_1.gst-plugins-bad

I played around a lot with the required packages to figure out why sound wouldn't work. Turns out we need the "bad" plugins only to avoid some ugly gstreamer warnings (for the "fakevideosink"). The "good" ones contain the required audio codec (`mpg123` for the mp3's in this app). And the base plugins provide `filesrc` and `GhostPad`, used by the tauri `asset` gstreamer plugin (which will be provided by the tauri hook).

I have no strong opinions on the ordering here and can restore that for a smaller diff if you prefer.
