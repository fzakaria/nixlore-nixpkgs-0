From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google Chrome complains that its SUID sandbox isn't configured correctly
Date: Sat, 06 Jun 2020 12:11:40 +0000
Message-ID: <89599.c640050334@nixpkgs.nixlore.dev>
In-Reply-To: <89599@nixpkgs.nixlore.dev>
References: <89599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89599#issuecomment-640050334
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, I guess this is due to `security.chromiumSuidSandbox.enable = true`. The legacy SUID sandbox is deprecated (AFAIK) and we should document this better in `security.chromiumSuidSandbox.enable`. IIRC some strange use cases are still left but as long as `chrome://sandbox/` displays `You are adequately sandboxed.` without the SUID sandbox it should not be used anymore.

Could you test if Google Chrome runs fine without `security.chromiumSuidSandbox.enable = true`?

Upstream documentation:
- https://bugs.chromium.org/p/chromium/issues/detail?id=598454
- https://chromium.googlesource.com/chromium/src.git/+/master/docs/linux/suid_sandbox.md
- https://chromium.googlesource.com/chromium/src.git/+/master/docs/linux/suid_sandbox_development.md
