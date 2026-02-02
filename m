From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] vikunja, vikunja-desktop: 0.24.6 -> 1.0.0
Date: Mon, 02 Feb 2026 06:44:33 +0000
Message-ID: <485860.c3833271523@nixpkgs.nixlore.dev>
In-Reply-To: <485860@nixpkgs.nixlore.dev>
References: <485860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485860#issuecomment-3833271523
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am also confused that the hash stays the same. However, I can confirm that the hash is correct by running the binary itself:

This is (unfortunately) a common mistake. We compile the vikunja server binary ourself and the code doesn't know what version it is, so we pass it to it via a goflag.

By changing the version number and not the hash, you'll get a new binary but with the old source code.
Nix will do the following when building vikunja-api:
1. Eval the derivation, hash it.
2. Do I have this hash in /nix/store, if yes, I'm finished
3. Do I have a derivation named `source` with the hash specified in `src.hash`?. If yes, this source gets used for building the binary!

So, please just change the hash to `lib.fakeHash` or `""` and rebuild and you'll see a hash change. There's also a tool called `nix-update` that simplifies that.

Side note: there is work to reduce this failure potential in Nixpkgs generally.
