From: "MaxWipfli" <MaxWipfli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insync: fix build
Date: Tue, 27 Oct 2026 15:42:06 +0000
Message-ID: <578975.c6446418028@nixpkgs.nixlore.dev>
In-Reply-To: <578975@nixpkgs.nixlore.dev>
References: <578975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578975#issuecomment-6446418028
X-GitHub-Login: MaxWipfli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the patch, I fully agree with removing `*.debug` files.

I am not really the biggest fan of the second part, however.

First, it is quite unclear in the code why this is needed. It would be great to add a comment to https://github.com/NixOS/nixpkgs/issues/576779 (or https://github.com/NixOS/patchelf/pull/672, https://github.com/NixOS/nixpkgs/issues/577387, or all of them), to make it a bit more transparent, and allow anyone touching this in the future to understand when it can be removed again.

Second, if you look at [the tracking issue](https://github.com/NixOS/nixpkgs/issues/577387), other packages have taken the approach of simply "reverting" `patchelf` instead, going back to v0.15.2 until the fixed version is merged into Nixpkgs. I suggest also taking that approach, since it feels a lot cleaner than shuffling around files just so `autoPatchelfHook` cannot find them. This would also avoid having to add `zlib` to the FHS environment.

What do you think?
