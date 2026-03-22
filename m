From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/trivial-builders: use structuredAttrs instead of passAsFile
Date: Sun, 22 Mar 2026 16:49:28 +0000
Message-ID: <498935.c4106579928@nixpkgs.nixlore.dev>
In-Reply-To: <498935@nixpkgs.nixlore.dev>
References: <498935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498935#issuecomment-4106579928
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of those PR should require less thinking now; the previous complicated handling of `structuredAttrs` doesn't seem to be necessary as there was already a fallback in place in case `$textPath` doesn't exist. I now only replaced `echo -n` with `printf "%s"` for better handling of large arguments in that part of the code.

* If `__structuredAttrs` is true, `$textPath` won't exist, but `$text` will be passed safely via `.attrs.sh` anyway.
* If `__structuredAttrs` is false, `passAsFile` will work as before.

`writeCBin` seems trivial to migrate to `__structuredAttrs` completely, while `symlinkJoin` needs some thinking but currently does *not* work with `__structuredAttrs` so I've chosen to force it to `false` for now while I work on it, but I can leave that part out.
