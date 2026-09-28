From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: composefs
Date: Mon, 28 Sep 2026 16:54:04 +0000
Message-ID: <567933.c5874627495@nixpkgs.nixlore.dev>
In-Reply-To: <567933@nixpkgs.nixlore.dev>
References: <567933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567933#issuecomment-5874627495
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the first test failure `test_objects` can probably be fixed by adding the `--skip-xattrs` argument to the `mkcomposefs` command.

Honestly this should also be fixed upstream, because [the generator script](https://github.com/composefs/composefs/blob/main/tests/gendir#L108) does check for compatiblity, but [the dumping script](https://github.com/composefs/composefs/blob/main/tests/dumpdir#L56) does not.

This worked before since it failed on the generator side, the list of attributes is always empty on the dumping side.
