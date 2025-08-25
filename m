From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop-bin: deprecate?
Date: Mon, 25 Aug 2025 20:25:38 +0000
Message-ID: <436458.c3221635416@nixpkgs.nixlore.dev>
In-Reply-To: <436458@nixpkgs.nixlore.dev>
References: <436458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436458#issuecomment-3221635416
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cctools.libtool` already exists, FWIW.

I would guess the WebRTC issue relates to this only applying to the Linux file:

```nix
  postPatch = ''
    substituteInPlace build/toolchain/linux/BUILD.gn \
      --replace-fail 'toolprefix = "aarch64-linux-gnu-"' 'toolprefix = ""'
```
