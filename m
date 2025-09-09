From: "agvantibo-again" <agvantibo-again@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/steam: cursor theme is not passed through to steam
Date: Tue, 09 Sep 2025 18:59:51 +0000
Message-ID: <437281.c3271927010@nixpkgs.nixlore.dev>
In-Reply-To: <437281@nixpkgs.nixlore.dev>
References: <437281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437281#issuecomment-3271927010
X-GitHub-Login: agvantibo-again
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Add a cursor theme to `environment.systemPackages`, and enable it (eg. using Refine or Gnome Tweaks in gnome)
> 
> * Open Steam, and see that after moving the cursor over certain parts of the window, the cursor reverts to a very tiny default cursor


Steam on NixOS launches in a separate FHS-compliant virtual file system for game compatibility, and this filesystem's image isn't built with themes from your `environment.systemPackages` installed. A workaround is to manually add themes and icons (including cursors) to `programs.steam.extraPackages`.
Programs wrapped in FHS usually come with an `extraPackages` option or a similar override.
