From: "bct" <bct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caddy: using withPlugins fails update on new caddy version
Date: Sat, 08 Nov 2025 17:12:39 +0000
Message-ID: <450289.c3506726071@nixpkgs.nixlore.dev>
In-Reply-To: <450289@nixpkgs.nixlore.dev>
References: <450289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450289#issuecomment-3506726071
X-GitHub-Login: bct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's desirable that the hash covers the Caddy source as well as the plugin sources, it's just difficult to fix.

There's a detailed comment about this here: https://github.com/NixOS/nixpkgs/issues/14671#issuecomment-2340365408

Relevant portion: 

> There is a major inconvenience with this however: Since it’s a fixed-output derivation we had to specify the expected output hash of this step and this hash, the vendorHash, now covers both Caddy itself as well as all its added dependencies – [...] this means that every time there is a minor update of Caddy in NixPkgs users’ systems will start encountering errors when upgrading!
