From: "peigongdsd" <peigongdsd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_48_=E2=86=92_49?=
Date: Sat, 22 Nov 2025 12:44:03 +0000
Message-ID: <440720.c3566682562@nixpkgs.nixlore.dev>
In-Reply-To: <440720@nixpkgs.nixlore.dev>
References: <440720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440720#issuecomment-3566682562
X-GitHub-Login: peigongdsd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > gnome 49 apps are extremely buggy why?
> > 
> > If they are, you should be opening an issue on nixpkgs for the application(s) with the bugs.
> 
> I was having a graphics issue that crashed my whole DE randomly. Apparently it's tied to lack of "native" support for Vulkan, which GNOME 49 is now asking for. I'm not going to open an issue because I know too little about this and I have too little time. I've fixed it, for now, with `home-manager.options.nixGL.vulkan.enable = true`.
> 
> update: it doesn't even fix all the issues. I give up.
> update update: as far as I can tell the issue was actually related to opengl drivers. `mesa` package version 2025.3.0 from unstable seems to be broken. Setting `hardware.graphics.package` to `pkgs.mesa` version 25.0.7 from `nixpkgs-25.05` seems to solve the issue.


I'm currently also facing problems on gtk4 apps with vulkan backend. Use GSK_BACKEND=ngl to switch the renderer to opengl fixed the issue.
