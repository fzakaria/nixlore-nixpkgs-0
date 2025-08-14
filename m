From: "Majitelll" <Majitelll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _010editor: 15.0.2 -> 16.0
Date: Thu, 14 Aug 2025 19:22:47 +0000
Message-ID: <433455.c3189620837@nixpkgs.nixlore.dev>
In-Reply-To: <433455@nixpkgs.nixlore.dev>
References: <433455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433455#issuecomment-3189620837
X-GitHub-Login: Majitelll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The program segfaults on starts and I had to specify `XKB_CONFIG_ROOT` in the wrapper:
> 
> ```
> makeWrapper $out/opt/010editor $out/bin/010editor \
>   --unset QT_PLUGIN_PATH \
>   --set XKB_CONFIG_ROOT "${xkeyboard_config}/share/X11/xkb"
> ```
> 
> But it's still not working as it fails to create the socket:
> 
> ```
> $ strace ./result/bin/010editor
> ...
> clock_nanosleep(CLOCK_REALTIME, 0, {tv_sec=0, tv_nsec=50000000}, NULL) = 0
> socket(AF_UNIX, SOCK_STREAM|SOCK_CLOEXEC|SOCK_NONBLOCK, 0) = 13
> connect(13, {sa_family=AF_UNIX, sun_path="/tmp/TForm010Ed-Mutex-34f4-64"}, 110) = -1 ENOENT (No such file or directory)
> close(13)                               = 0
> ```
> 
> Not sure how to proceed from here, to be honest.

On MacOS? Because it works for me on Linux.
