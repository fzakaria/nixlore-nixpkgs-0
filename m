From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: leave comment why ffmpeg was pinned
Date: Mon, 26 Jan 2026 21:53:41 +0000
Message-ID: <483790.rc2729402885@nixpkgs.nixlore.dev>
In-Reply-To: <483790.rc2726006833@nixpkgs.nixlore.dev>
References: <483790@nixpkgs.nixlore.dev> <483790.rc2726006833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483790#discussion_r2729402885
X-GitHub-Login: kirillrdy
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

i'll just add, i did a bit more digging

firefox doesn't use libva from ffmpeg, firefox wrapper injects full libva, which explains why hardware acceleration worked despite ffmpeg-headless having libva-minimal

as for closure  size, i only tested installation-cd-graphical-base.nix it gave reduction of 60Mb in final iso

I'll leave it at this.
