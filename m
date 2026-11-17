From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compressDrv: add an option to remove compressed sidecars if larger
Date: Tue, 17 Nov 2026 19:57:57 +0000
Message-ID: <553656.c6959299701@nixpkgs.nixlore.dev>
In-Reply-To: <553656@nixpkgs.nixlore.dev>
References: <553656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553656#issuecomment-6959299701
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @philiptaron , thanks for your review!

> Hey @motiejus, looking at the numbers, I'm not sure any of this complexity pays for itself.
> 
> Measuring gitea's assets, only about 25 compressed files come out not smaller, all from originals under 240 bytes, about 4 KB in total. I didn't actually try this out, but with `nginx gzip + gzip_static`, removing them will likely make nginx compress those files on every request.

I no longer use gitea and use this in my personal websites to compress large assets, like >1MiB wasm blobs or JS bundles; so it's quite valuable for my use case. And br-compression is quite felt on those large assets.

> The existing `extraFindOperands = "-size +256c"` seems like it covers this case well. If so, I'd rather document that than add an option.

Happy to document it.

> The actual implementation also suffers from doing an eval of filenames in shell context, and that too is another reason not to do this.

Great catch, happy to fix it.

Pleas clarify -- do you object to the change itself, or `compressDrvWeb` in general? Or is `changes required` because of the eval of filenames in shell context (easy to fix), or a higher-level concern?

If you feel like it's a bad approach (it's ok, won't take offense), we can also freeze/mark it deprecated ; it's small enough for everyone to implement their own derivation.
