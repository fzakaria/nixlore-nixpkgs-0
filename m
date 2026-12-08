From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: add gettext to build inputs on Darwin
Date: Tue, 08 Dec 2026 16:03:19 +0000
Message-ID: <596410.c7522793507@nixpkgs.nixlore.dev>
In-Reply-To: <596410@nixpkgs.nixlore.dev>
References: <596410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596410#issuecomment-7522793507
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh! thanks for digging into it, that makes sense to me. i didn't realize versions were different, sorry (though interestingly enough, cherry-picking 47a92d6b059ccf975ec210c0fd8879511d2b2708 to that branch does still build).

it's not immediately obvious to me what changed to cause it happen; there's a bunch of components here messing with each other. my presumption is that there's a missing include *somewhere* in this stack, but i'm not sure why or where. it does look like fontconfig tries to make gettext and the features that use it optional based on the presence of libintl.h, but i wouldn't be too surprised if there's something else here changed by the libiconv impl or something. or some other unrelated change on staging.

(upstream has also fully migrated away from the autotools build, which we use, and which seems to have some different behavior than the meson build. would also not be surprised if it's something there; the meson at least [seems to check for `libintl.h` from gettext](https://gitlab.freedesktop.org/fontconfig/fontconfig/-/blob/2be020f4742399522b8a4cb8e8146dd1d6fe7656/meson.build#L280-288), which i can't tell if the autotools build does.)

but either way, this fix makes enough sense to us, in the sense that we don't expect it to cause issues. we don't have the resources to build fontconfig on current staging on darwin to test the different configurations right now, but at least diff seems fine based on our reading of the upstream build systems.
