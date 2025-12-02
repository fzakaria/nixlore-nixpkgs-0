From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htb-toolkit: 0-unstable-2025-03-15 -> 0-unstable-2025-08-12
Date: Tue, 02 Dec 2025 04:55:34 +0000
Message-ID: <436749.rc2579579712@nixpkgs.nixlore.dev>
In-Reply-To: <436749.patch.16c3e66bb6be@nixpkgs.nixlore.dev>
References: <436749@nixpkgs.nixlore.dev> <436749.patch.16c3e66bb6be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436749#discussion_r2579579712
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/htb-toolkit/package.nix b/pkgs/by-name/ht/htb-toolkit/package.nix
> @@ -44,8 +45,6 @@ rustPlatform.buildRustPackage {
>    ];
>  
>    postPatch = ''
> -    substituteInPlace src/manage.rs \
> -      --replace-fail /usr/share/icons/htb-toolkit/ $out/share/icons/htb-toolkit/

Regarding the icon and so that the executable shows up in KDE's search bar with the proper icon, I believe it would be better to make a desktopEntry (pkgs.makeDesktopItem)

Not sure if these resources could help : 
 https://discourse.nixos.org/t/generate-and-install-a-desktop-file-along-with-an-executable/42744/3

https://discourse.nixos.org/t/what-is-the-recommended-use-of-makedesktopitem-how-to-setup-the-icon-correctly/13388/2
