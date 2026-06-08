From: "Myzel394" <Myzel394@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] navidrome: Use tinygo + wasm & zip shrinking to reduce output size
Date: Mon, 08 Jun 2026 07:06:25 +0000
Message-ID: <529095.c4646230107@nixpkgs.nixlore.dev>
In-Reply-To: <529095@nixpkgs.nixlore.dev>
References: <529095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529095#issuecomment-4646230107
X-GitHub-Login: Myzel394
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For example this doesn’t fit any other navidrome use case and navidrome isn’t built here or in its own repo with tinygo

No, why would Navidrome itself need to be built using tinygo? I don't understand the comparison here

> Why should we use a different toolchain that lags in compatibility behind mainstream go that should yield the same functionality but smaller binary size?

Because it's officially recommended by Navidrome (https://github.com/navidrome/navidrome/blob/master/plugins/README.md#go-with-tinygo-recommended) and yields much smaller file sizes. Navidrome aims for tinygo, and thus the best support is to use that recomendation.

> And will it be a problem when go is updated but not tinygo and now they potentially resolve modules differently?

tinygo seems to be lacking a bit behind the official Go toolchain. Right now, Go 1.26 is out, but tinygo only supports up to Go 1.25

> this is the symptom. Why does tinygo need a home dir. if I’m on the hook for supporting tiny go suddenly I need to understand the new things needed for it to work

I don't know why tinygo needs it, but setting a `$HOME` directory is not that uncommon, I don't see why this would be a problem here.


Regarding the other concerns you raised, for that I'd need to take a deeper look at how tinygo works, I just opened this PR cause it worked for me and all currently existing plugins. I took inspiration from a different nixpkgs that uses tinygo and it used the same procedure as here.
