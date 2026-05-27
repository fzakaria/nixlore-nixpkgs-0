From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luarocks-packages-updater: normalize license metadata
Date: Wed, 27 May 2026 07:31:02 +0000
Message-ID: <523736.c4552424391@nixpkgs.nixlore.dev>
In-Reply-To: <523736@nixpkgs.nixlore.dev>
References: <523736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523736#issuecomment-4552424391
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * `"MIT/X11"`

This is probly `lib.licenses.x11` also known as the MIT X11 variant.
Could also mean either Expat (what most refer to as just MIT) or X11 variant, so `lib.licenses.OR [ lib.licenses.mit lib.licenses.x11 ]`.

>     * `"GPLv3+ and other free licenses"`

We should note that it also contains other licenses like this `lib.licenses.AND [ lib.licenses.gpl3Plus lib.licenses.free ]`

>     * `"Public domain"`

Should just use `lib.licenses.publicDomain`, even though most of them are probably not really under public domain but some other license like `CC0` or `unlicense` which try to conway the meaning of public domain, as in some regions public domain does not exitst or as some regulation that need specific conditions to be fullfield to be public domain.

>     * `"LGPL"` - I guess this one is tricky, because we don't know which GPL version`

not sure either about this one in some cases we just marked them as `lib.licenses.free` in other we picked the lowest known verion in the ecosystem and used the or later variant.

>     * `"BSD"` - ditto (which version?)

In most cases people mean BSD3 when they just say BSD.

>     * `"MIT/X license"` - dual licensed, I guess. Perhaps we should pick one?

Same as `"MIT/X11"` i would say.

>     * `"UNKNOWN"` - Should probably default to `lib.licenses.unfree`?

Yes, definitely. `lib.licenses.unfree`
