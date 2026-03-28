From: "MichailiK" <MichailiK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google Chrome: Stopped rendering CJK characters
Date: Sat, 28 Mar 2026 21:00:39 +0000
Message-ID: <463615.c4148804975@nixpkgs.nixlore.dev>
In-Reply-To: <463615@nixpkgs.nixlore.dev>
References: <463615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463615#issuecomment-4148804975
X-GitHub-Login: MichailiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is reproducible on the NixOS graphical installer images.

With `fonts.enableDefaultPackages` enabled, the only CJK font NixOS comes bundled with is Unifont. Unifont is a bitmap/pixel font. Chromium seems to no longer be able to render Unifont (or maybe all bitmap fonts?) which is why CJK characters have become invisible.

I haven't figured out why Chromium fails to render Unifont (or all bitmap fonts?) yet, but the simplest fix is to use a vector font with CJK characters.

I've made a proposal of adding a vector CJK font to the default font packages, since (I think) only having a bitmap CJK font by default is bad UX to begin with anyway:

- #504486
