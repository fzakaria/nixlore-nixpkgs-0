From: "viitana" <viitana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rpcs3: error loading libwolfssl
Date: Fri, 22 May 2026 22:48:14 +0000
Message-ID: <518208.c4523176269@nixpkgs.nixlore.dev>
In-Reply-To: <518208@nixpkgs.nixlore.dev>
References: <518208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518208#issuecomment-4523176269
X-GitHub-Login: viitana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick workaround I found for now was to make the build link libs statically:

```nix
(pkgs.rpcs3.overrideAttrs (prev: {
  cmakeFlags = prev.cmakeFlags ++ [ (lib.cmakeBool "BUILD_SHARED_LIBS" false) ];
}))
```
