From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google Chrome complains that its SUID sandbox isn't configured correctly
Date: Tue, 16 Jun 2020 05:01:25 +0000
Message-ID: <89599.c644532117@nixpkgs.nixlore.dev>
In-Reply-To: <89599@nixpkgs.nixlore.dev>
References: <89599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89599#issuecomment-644532117
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Googling around, I find <https://github.com/NixOS/nix/issues/2404>, and indeed, even if I un-raise the user namespace limit, setting the sysctl variable `kernel.unprivileged_userns_clone` to 1 per <https://github.com/NixOS/nix/issues/2404#issuecomment-418844106> results in—
```
$ unshare --user --pid echo Success
Success
```
—and Chromium's using its user namespace sandbox, according to &lt;chrome://sandbox&gt;. Google Chrome also now runs and reports using its user namespace sandbox; however, even though &lt;chrome://sandbox&gt; says that it's "adequately sandboxed", Chrome complains to stderr that it isn't quite entirely sandboxed:
```
[0616/041212.034630:ERROR:nacl_helper_linux.cc(308)] NaCl helper process running without a sandbox!
Most likely you need to configure your SUID sandbox correctly
```
Notably, this error message seems to be emitted when and only when Chrome is shut down.

However, reading up on it, I'm more inclined to stick with `kernel.unprivileged_userns_clone=0`, and, with that being the default in Debian, I'm not inclined to expect it soon to become unsupported.
