From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: 1.54.0 -> 1.56.1
Date: Fri, 12 Dec 2025 06:56:04 +0000
Message-ID: <460313.c3645177229@nixpkgs.nixlore.dev>
In-Reply-To: <460313@nixpkgs.nixlore.dev>
References: <460313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460313#issuecomment-3645177229
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Kind of a silly question, but how is this package supposed to work?
> 
> I installed it in a flake and added it to a .mcp.json for Claude Code to use. My thought was that this would immediately give me an MCP server with separate browser instances Claude could launch to test frontend code, get and describe screenshots of websites to me, etc. What I found was a few things:
> 
>     * I don't remember the specifics, but one was ref invalidations. Claude couldn't seem to keep a persistent connection to the site, so one-shot operations were fine. Any multi-shot operation, like navigating a flow by clicking an element or filling out a form, failed because the refs were invalidated between separate sessions, and it seemed like each command ran separately.
> 
>     * Blank screenshots. I'm blind, so my biggest use case is getting Claude to screenshot websites I create, run image analysis, and tell me whether what I'm doing even looks good. But it kept getting blank screenshots.
> 
> 
> I basically put it in a Podman container with nix installed, ran with `--dangerously-skip-permissions`, and had it brute-force a solution. Apparently it needed a bunch of additional library dependencies, which it claimed couldn't be simply adapted from the Chromium derivation directly. It also needed to create a blank/simple fontconfig entry so screenshots had an actual font to render text with.
> 
> I'm happy to share these changes, but my initial expectation was that I'd just install this package and maybe somehow inject a separate chromium/firefox into the package environment to get it working. So maybe I'm holding it wrong, as it were? Is there some way to get this package working, unmodified or lightly modified, in a way suitable to be minimally installed in a flake's devshell? Has it been tested with persistent sessions and screenshots?
> 
> Could also be that with a Nix-installed fontconfig it works fine, at least as far as that particular issue goes. My setup is Nix installed into a Debian devcontainer so it's not quite as minimal of a dev environment as vanilla Nix, and maybe Nix's fontconfig integrates better.
> 
> I'd be interested to know how others are using this, and whether you get persistent sessions and non-blank screenshots.

Interesting usage of Claude Code. Thank you for sharing!
