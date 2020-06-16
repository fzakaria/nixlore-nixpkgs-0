From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google Chrome complains that its SUID sandbox isn't configured correctly
Date: Tue, 16 Jun 2020 12:45:37 +0000
Message-ID: <89599.c644739413@nixpkgs.nixlore.dev>
In-Reply-To: <89599@nixpkgs.nixlore.dev>
References: <89599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89599#issuecomment-644739413
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://chromium.googlesource.com/chromium/src.git/+/master/docs/linux/suid_sandbox.md mentions an environment variable CHROME_DEVEL_SANDBOX to set the path of the SUID sandbox executable, but Chrome doesn't seem to respect this on NixOS:

It could be that `CHROME_DEVEL_SANDBOX` is deprecated, at least for Chromium we seem to require a patch for this to work correctly: [chromium/common.nix#L168](https://github.com/NixOS/nixpkgs/blob/d282a7e07f4df1585b399445d45bfb29605d4379/pkgs/applications/networking/browsers/chromium/common.nix#L168)

I did also just test setting `CHROME_DEVEL_SANDBOX` and `strace` shows that it still accesses the sandbox binary in the Nix store (which isn't SUID). It might work if we replace that binary with a symlink to the SUID sandbox.

> —but, when I had it using the unprivileged-user-namespace sandbox, it reported the last feature as nonfunctional:

That's ok (technically not ideal of course, but still adequate as the page concludes), this basically depends on `kernel.yama.ptrace_scope` and also affects other distributions.
