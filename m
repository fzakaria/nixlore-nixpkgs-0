From: "Trivaris" <Trivaris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Sat, 07 Feb 2026 19:13:08 +0000
Message-ID: <487045.c3865121745@nixpkgs.nixlore.dev>
In-Reply-To: <487045@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#issuecomment-3865121745
X-GitHub-Login: Trivaris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried out adding
```nix
(
  pkgs.runCommand "millennium-libXtst-shim" {
    meta.priority = 10;
  } ''
    mkdir -p $out/lib
    ln -s ${pkgs.millennium}/lib/libmillennium_bootstrap_86x.so $out/lib/libXtst.so.6
  ''
)
```

to extraPkgs and removing extraProfile entirely and it worked, is that acceptable?
