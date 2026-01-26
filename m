From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: leave comment why ffmpeg was pinned
Date: Mon, 26 Jan 2026 01:38:16 +0000
Message-ID: <483790.rc2726129824@nixpkgs.nixlore.dev>
In-Reply-To: <483790.rc2726005421@nixpkgs.nixlore.dev>
References: <483790@nixpkgs.nixlore.dev> <483790.rc2726005421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483790#discussion_r2726129824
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

@mweinelt is correct, it just boils down what libav vs libav-minimal, currently its this
```
libvdpau.so.1                                                                                                                                                                               
libX11.so.6                                                                                                                                                                                  libXau.so.6                                                                                                                                                                                 
libxcb.so.1                                                                                                                                                                                 
libXdmcp.so.6                                                                                                                                                                                libXext.so.6
```
looking at
https://github.com/mozilla-firefox/firefox/blob/main/dom/media/platforms/ffmpeg/FFmpegLibWrapper.h

it looks like libav is only used for compute and not rendering

as for avva, headless ffmpeg is built with vaapi and hardware accelerated decoding seems to be workin
https://github.com/user-attachments/assets/757bd501-c19e-46cb-91f5-849150d6efa3
