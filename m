From: "Notarin" <Notarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where should DLLs be installed?
Date: Sat, 27 Sep 2025 19:55:07 +0000
Message-ID: <431820.c3342008416@nixpkgs.nixlore.dev>
In-Reply-To: <431820@nixpkgs.nixlore.dev>
References: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820#issuecomment-3342008416
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@greg-hellings 
> It seems odd to recreate the whole structure from the root up, doesn't it?

I don't totally think so. I think it could could lightly applies to the same extent the same behavior is lightly applied to normal UNIX. AFAIK we usin `bin`, `lib`, and other dirs for general fs compliance. Windows is vastly different than pretty much all of the OSes supported so far, so it makes sense to make a similarly different solution.
I agree that recreating the root dir *totally for every case* is def not the correct scope, but I think recreating some not too deep key dirs makes sense, as we literally already do for *NIX.

> For apps that are cross compiled or cross platform it is not uncommon to open a directory like that and find the familiar bin, lib, and even etc or share directories inside of it

Except all of these are *NIX operating systems, no? Thus should be treated with the same *NIX compliance. Windows is not *NIX.

I'm not pushing this too hard, but I think it makes sense to give Windows the same treatment we do *NIX instead of trying to shoehorn the *NIX fs hier into Windows.
