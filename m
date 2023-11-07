From: "zoechi" <zoechi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google Chrome complains that its SUID sandbox isn't configured correctly
Date: Tue, 07 Nov 2023 14:20:34 +0000
Message-ID: <89599.c1798623991@nixpkgs.nixlore.dev>
In-Reply-To: <89599@nixpkgs.nixlore.dev>
References: <89599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89599#issuecomment-1798623991
X-GitHub-Login: zoechi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run into this when I tried a hardened kernel (5.6)
I also found 
- https://github.com/netblue30/firejail/issues/3754
- https://authmane512.medium.com/solve-the-suid-sandbox-helper-binary-was-found-but-is-not-configured-correctly-3-solutions-4f1425a9a76c

`google-chrome-stable --no-sandbox` allows to run Chrome but probably not worth it.
I don't know if `sysctl kernel.unprivileged_userns_clone=1` is better, but it also works around it.

Also all Electron apps seem to be affected.
