From: "nilathedragon" <nilathedragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: keystone
Date: Wed, 08 Oct 2025 22:41:43 +0000
Message-ID: <449493.c3383465110@nixpkgs.nixlore.dev>
In-Reply-To: <449493@nixpkgs.nixlore.dev>
References: <449493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449493#issuecomment-3383465110
X-GitHub-Login: nilathedragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build keystone by using [one of the open PRs](https://github.com/keystone-engine/keystone/pull/593) like this:

```
pkgs.keystone.overrideAttrs (prev: {
    src = pkgs.fetchFromGitHub {
      owner = "lockbox";
      repo = "keystone";
      rev = "667cce956ce9c3b2ec7eb30d23198deb9596b427";
      hash = "sha256-BofEFbPkpCEmBMg9rlSySeOXI91cdWNP2pPWIMqvV2M=";
    };
  });
```

It will do as a temporary workaround.
