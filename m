From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: leave comment why ffmpeg was pinned
Date: Mon, 26 Jan 2026 21:45:43 +0000
Message-ID: <483790.rc2729380558@nixpkgs.nixlore.dev>
In-Reply-To: <483790.rc2726006833@nixpkgs.nixlore.dev>
References: <483790@nixpkgs.nixlore.dev> <483790.rc2726006833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483790#discussion_r2729380558
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -11,7 +11,7 @@
>    writeText,
>  
>    ## various stuff that can be plugged in
> -  ffmpeg_7,
> +  ffmpeg-headless,

I find that hard to evaluate because this also concerns things like pulse support which I don't use. I'd rather err on the side of caution here.

In general however, headless vs standard is meant as a semantic difference; an interface. Please use the standard variant unless it's an explicitly headless component that will never do headed things.

@jopejoe1 and I were thinking about removing hw accel from the headless variant for instance.

If you want to minimise your closure, please do so in your own config.
