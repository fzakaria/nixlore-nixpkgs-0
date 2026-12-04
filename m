From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio: support aarch64-darwin
Date: Fri, 04 Dec 2026 14:19:23 +0000
Message-ID: <591713.rc4800992147@nixpkgs.nixlore.dev>
In-Reply-To: <591713.patch.ff393d727d36@nixpkgs.nixlore.dev>
References: <591713@nixpkgs.nixlore.dev> <591713.patch.ff393d727d36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591713#discussion_r4800992147
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix

I've tested this on a Mac mini (M2, macOS 27.2) and everything works as expected: I tried capture, browser source, recording with sound and using Metal. The update script also works. 

But I have a concern: are you willing to maintain this too? If you are, I'd suggest adding yourself as maintainer of the package. The changes are not trivial, and someone else will take some time to understand how to fix it if it breaks, plus it can break during an update that wasn't tested on darwin, with no one to fix it. `darwin-ninja.patch` is only applied on darwin, so an update built only on linux still passes and the breakage can go unnoticed.

I can help co-maintain the darwin platform for OBS, but I'd feel more confident about this PR if you are also on board, considering its size and maintenance burden. :) I'm taking a look into the plugins and other details, but I can confirm it works.
