From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic: use -static-pie rather than -static
Date: Thu, 19 Mar 2026 08:24:38 +0000
Message-ID: <500172.c4088558111@nixpkgs.nixlore.dev>
In-Reply-To: <500172@nixpkgs.nixlore.dev>
References: <500172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500172#issuecomment-4088558111
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I played around a bit more. The `libev` issue can be fixed with patching the startfile selection to prefer -static-pie over -static. Imho that just makes more sense, aligns GCC with clang and should be submitted upstream.

After fixing that locally I ran into
```
x86_64-unknown-linux-musl-ld: -r and -pie may not be used together
```
in busybox and the granular nix modules. This is actually quite difficult to fix. The only options I can see at the moment are patching the source again to prefer `-r` over `-static-pie` or handle it in ld-wrapper.
