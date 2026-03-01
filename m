From: "CrystalSplitter" <CrystalSplitter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ergochat: ergochat module defaults to opening the 6667 port
Date: Sun, 01 Mar 2026 00:15:03 +0000
Message-ID: <494626.c3978683361@nixpkgs.nixlore.dev>
In-Reply-To: <494626@nixpkgs.nixlore.dev>
References: <494626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494626#issuecomment-3978683361
X-GitHub-Login: CrystalSplitter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can understand how "let's just get it running" is a desirable goal, though I feel it's very weird that because of these defaults, you have to go through extra effort to make it secure-by-default.

Would it not be better to have that as an example config instead of defaulting to opening the plaintext port? Setting up the secure configuration would be tricky without having access to certificates, so I actually don't suggest using TLS as a default. But really I feel it should be no listeners at all? And if we really do want plaintext, easy enough to just copy over the example still.

There's a lot of places that the Nix Module's config diverges from both the traditional.yaml and the default.yaml, and the default config is quite long (I originally assumed it matched the default.yaml quite closely). It's easy to miss something that needs to be overridden. For example, this module has no Opers set up, and allows open registration where people can send passwords only through plaintext.

Would you at least be amenable to providing an example config with `lib.mkForce` for a secure connection? Or at least a warning about the insecurity of the defaults?
