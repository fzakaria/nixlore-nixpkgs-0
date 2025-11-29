From: "Sewer56" <Sewer56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: 0.8.1 -> 0.8.2
Date: Sat, 29 Nov 2025 18:42:34 +0000
Message-ID: <466188.c3591861592@nixpkgs.nixlore.dev>
In-Reply-To: <466188@nixpkgs.nixlore.dev>
References: <466188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466188#issuecomment-3591861592
X-GitHub-Login: Sewer56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diff on @Aleksanaa 's comment doesn't take me to the right place, so I've been guessing this has been based on diff of `get_egl_proc_address`.

Looking at the code, it seems the diff replaced `real_dlopen` (presumably original is hooked?), with `eh_find_obj`. Same for getting `eglGetProcAddress`.

Reading this, it appears this looks for an already loaded in library https://github.com/flightlessmango/MangoHud/blob/516c55b902c866a60b023f09d02762253f7f9961/src/elfhacks.c#L243 ; rather than issuing a load call, and using the fd/handle from the load command.

So in this case, it should be moreso up to the game itself to load `libegl`; if MH is only looking for an instance that's already loaded. I don't think there's anything actionable here.
