From: "fmbearmf" <fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: widevine-cdm: x86 Google CDN returns 404
Date: Fri, 29 Aug 2025 04:20:30 +0000
Message-ID: <435671.c3235667115@nixpkgs.nixlore.dev>
In-Reply-To: <435671@nixpkgs.nixlore.dev>
References: <435671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435671#issuecomment-3235667115
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update on this.
I looked through the Firefox codebase to see where they get Widevine from.
Firefox fetches it at runtime, but it's mostly the same.

Turns out Google does still host the latest version of Widevine, but in .crx3 extension format.

So the new way to fetch Widevine could be:
- Grab the extension URL found [here](https://github.com/mozilla-firefox/firefox/commit/9bdab2bee77d7ac210d4dc9a205b8167e71a3851#diff-d07f2fd82e54f00f055e3ba27f2b0e631abc56d39b792e84e98f4739562e2e9dR28)
- Fetch it.
- Use go-crx3 to unpack it.
- Install the manifest, LICENSE, and libwidevine.so as before.

I'll see about implementing this in Nix.
