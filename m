From: "dizzyinez" <dizzyinez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hyprland: wrapper drops TZDIR causing applications to fail to parse time zone
Date: Thu, 02 Jul 2026 04:19:06 +0000
Message-ID: <526193.c4862157480@nixpkgs.nixlore.dev>
In-Reply-To: <526193@nixpkgs.nixlore.dev>
References: <526193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526193#issuecomment-4862157480
X-GitHub-Login: dizzyinez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also having the same issue as prev. Current workarounds are to either set it in hyprland's config or wrap every jack client with pw-jack. I think users are gonna expect things set in environment.sessionVariables to be set in a window manager session which makes this difficult identify as an issue u_u. I also think re-setting the env vars after cap_sys_nice is dropped is probably the best approach but I'm not totally sure how to ensure that happens *after* the cap is dropped but *before* hyprland spawns anything else (or just get rtkit upstream that might be easier)
