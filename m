From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cadabra2: fix build with boost 1.89
Date: Wed, 25 Mar 2026 08:49:36 +0000
Message-ID: <502383.rc2986729817@nixpkgs.nixlore.dev>
In-Reply-To: <502383.rc2973398070@nixpkgs.nixlore.dev>
References: <502383@nixpkgs.nixlore.dev> <502383.rc2973398070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502383#discussion_r2986729817
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cadabra2/package.nix b/pkgs/by-name/ca/cadabra2/package.nix

Then let's disable install check for now.
```
  # doInstallCheck = !enableBuildAsCppLibrary;
  doInstallCheck = false; # FIXME: remove this line and uncomment the above after next release
```

btw, I checked https://github.com/kpeeters/cadabra2/blob/0afcc652660a5c1101de6541b65f6b8869b7ce0a/cmake/version.cmake and realized we should patch this file to make the build reproducible. I'll submit a separate PR to solve the version mismatch later.
