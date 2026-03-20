From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quake-shareware: init at 1.06
Date: Fri, 20 Mar 2026 13:29:54 +0000
Message-ID: <501176.c4097983844@nixpkgs.nixlore.dev>
In-Reply-To: <501176@nixpkgs.nixlore.dev>
References: <501176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501176#issuecomment-4097983844
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be neat to have the source ports bring in pak0.pak by default because if my understanding is correct pak0.pak is the same in both the shareware and registered versions of 1.06, so to play the other episodes the user only needs to provide pak1.pak which is pretty cool.

The idea would be if you included `quake-shareware` as an input and in one of the phases copied the files into the source port's closure, it would be available to load. And, presumably, just work. (ie, user runs `nix run nixpkgs#ironwail` with no proprietary data or basedir set, and the shareware episode loads.) I know with `ironwail` and `quakespasm` you have to set the basedir, 'cause there's no config file you can use to set scan precedence, a la `uzdoom` and Doom ports. So it'd have to be smart on allowing running the shareware version easily and allowing the user to add a basedir.

I like the idea of importing the proprietary data as an option. There'd have to be some sort of logic for choosing between launching shareware and full game. Maybe two separate desktop entries for shareware and full game. There are lots of options to pursue.

> I haven't looked at what's going on in the source port packages, and I also don't know that much about quake modding so I can't say if excluding the id1 folder is ever mandatory for a mod and if ports take care of that or if we would need to account for that.

In my experience, id1 and PAK0/PAK1 are always required. I haven't been super up to date on q1 mods, so that might no longer be the case.

> this is what I didn't understand about the unfree stuff, why does the src get cached? This is desirable for this package but seeing as I don't know why the caching happens I guess we'll just have to wait and see if it happens for this package too.

No idea on this part. Someone much smarter than me would have to explain.
