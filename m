From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] porn-vault: fix build with system zstd
Date: Wed, 11 Nov 2026 01:48:18 +0000
Message-ID: <586371.c6784588912@nixpkgs.nixlore.dev>
In-Reply-To: <586371@nixpkgs.nixlore.dev>
References: <586371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586371#issuecomment-6784588912
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> oh, sorry. have you tried adding an entry for `zstd-sys` to pkgs/build-support/rust/default-crate-overrides.nix? that would be the place to fix this more generically, if it works.

uhh, the entry's already there actually:
```nix
  zstd-sys = attrs: {
    ZSTD_SYS_USE_PKG_CONFIG = true;
    nativeBuildInputs = [ pkg-config ];
    buildInputs = [ zstd ];
  };
```

curious why this appears to not be having effect here.
