From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zotero: fix build by reviving prebuilt Firefox 140 ESR
Date: Wed, 14 Oct 2026 07:29:31 +0000
Message-ID: <572466.c6163237328@nixpkgs.nixlore.dev>
In-Reply-To: <572466@nixpkgs.nixlore.dev>
References: <572466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572466#issuecomment-6163237328
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomodachi94 Thanks for having a look at this. However, I think you underestimate the amount of patching that is probably required to make Zotero 10 build and also work properly with Firefox 153. Each time Zotero updated the base Firefox version, they released it as a new major Zotero version. As an analogy, I was thinking about taking the Tor Browser patches for Firefox 140 and trying to build it against Firefox 153 (they also patch C++ code, Zotero only JavaScript). Or trying to use Brave patches for Chromium version x on top of Chromium version x+1 (they also modify C++, but only have to adjust to changes made in a couple of weeks compared to the Firefox ESR update with one year of changes). That won't work and requires major internal changes.

The magic script to morph Firefox into Zotero is at `app/scripts/fetch_xulrunner`, and it alone has [seven commits](https://github.com/zotero/zotero/commits/main/app/scripts/fetch_xulrunner) to make Zotero just buildable with the new Firefox code.
But to also adjust to new UI elements etc., Zotero has additional 47 commits with ["153"](https://github.com/search?q=repo%3Azotero%2Fzotero+153&type=commits) or ["fx153"](https://github.com/search?q=repo%3Azotero%2Fzotero+fx153&type=commits) in them.
I hope you agree this is too much to patch around. It would be easier and probably also more reliable to just take the current development state of Zotero 11 than to frankenstein a Zotero 10 that builds and kinda works with Firefox 153.
