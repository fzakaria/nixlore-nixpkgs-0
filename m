From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naps2: 7.5.3 -> 8.2.1
Date: Wed, 27 Aug 2025 03:10:09 +0000
Message-ID: <434597.c3226592672@nixpkgs.nixlore.dev>
In-Reply-To: <434597@nixpkgs.nixlore.dev>
References: <434597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434597#issuecomment-3226592672
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > The "About" button doesn't appear to be working. I just get: "Marshaling clicked signal" in the console. Is this the same for you?
> > > Probably not related to the nixpkgs PR anyway. Still, thought I'd mention it.
> > 
> > 
> > @Elias-Graf I too had this issue. It occurs if you do not have the Adwaita font package installed.
> > I am not sure if the naps2 package here should be made to provide it or not.
> 
> I personally would include it, since the program doesn't work correctly without it. But I'm not speaking with any authority here.

In the current nixpkgs version of NAPS2, an image is used for the donate button in the about dialog. Since that time, an upstream commit (https://github.com/cyanfish/naps2/commit/13aab9806b20c7bca23811f48f3d0cd32fbc2139) changed that, rather rendering the button with actual text.

As the application is using GTK, the font used is the font specified by the GTK configuration. For example, using gnome-tweaks one can change the font used. Based on this, it is not guaranteed that the font will be the same for all users, so I would not include a font in the package definition.

That said, I would expect the application to gracefully fail and use some form of fallback if the font is not present. I have applied a patch that achieves this outcome. It works on my local build.
