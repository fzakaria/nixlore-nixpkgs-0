From: "Kitt3120" <Kitt3120@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: segfaulting
Date: Sun, 12 Oct 2025 21:11:36 +0000
Message-ID: <448456.c3395357885@nixpkgs.nixlore.dev>
In-Reply-To: <448456@nixpkgs.nixlore.dev>
References: <448456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448456#issuecomment-3395357885
X-GitHub-Login: Kitt3120
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem here on 20.0.1 and 20.2.1, even after fully uninstalling DaVinci. Existing projects do not load, even if I just created them, and previews of imported media do not show up. I also can't play any videos in my timeline. When quitting DaVinci, the resolve process still keeps running.

Running KDE Plasma, tested on nixos-unstable and master branch (currently at e54b4028f6026e21be1aa658eb2f17eae9fc0372)

Idk if it's relevant, but I noticed the following in my logs:

```
0x7fb2ae3d7000 | DVIP                 | ERROR | 2025-10-12 23:06:47,839 | Failed to create OpenCL context:

DVIP Exception: OpenCL error
 - API: OpenCL
 - API Error Code: Unknown CL error. (-1000)
 - Call stack:
   1   resolve                                 0x9bbdfc2 
   2   resolve                                 0x9c5dcc6 
   3   resolve                                 0x9c5d2c0 
   4   resolve                                 0x9c5c15e 
   5   resolve                                 0x9c3c119 
   6   resolve                                 0x9c400cc 
   7   resolve                                 0x7a4e16e 
   8   resolve                                 0x7a5090b 
   9   resolve                                 0x7a50e6a 
   10  resolve                                 0x7a5718f 
   11  libc.so.6                          0x7fb4d229a97a 
   12  libc.so.6                          0x7fb4d2322d2c 

0x7fb2ae3d7000 | GPU.SingleBoardMgr   | ERROR | 2025-10-12 23:06:47,839 | Failed to initialize OpenCL board manager for "AMD Radeon RX 7900 XTX" (gpu:96b9a92e.77936506): Failed to initialize OpenCL context
0x7fb2afbda000 | GPU.SingleBoardMgr   | ERROR | 2025-10-12 23:06:47,839 | Failed to initialize SingleBoardManager.
0x7fb2afbda000 | GPU.MultiBoardMgr    | ERROR | 2025-10-12 23:06:47,839 | Failed to initialize board manager for gpu:96b9a92e.77936506.
```
