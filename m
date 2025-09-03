From: "SaltyKitkat" <SaltyKitkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxManualConfig
Date: Wed, 03 Sep 2025 01:01:46 +0000
Message-ID: <438900.c3247297890@nixpkgs.nixlore.dev>
In-Reply-To: <438900@nixpkgs.nixlore.dev>
References: <438900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438900#issuecomment-3247297890
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

related: [#402198](https://github.com/NixOS/nixpkgs/pull/402198)

With ccache, the `stdenv.cc.cc.version` is ccache version(in this case 4.11.3), instead of real clang version.
So using `-I${lib.getLib stdenv.cc.cc}/lib/clang/${lib.versions.major stdenv.cc.cc.version}/include` will not work.
