From: "stefanboca" <stefanboca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glean: init at 1.5.0
Date: Wed, 16 Sep 2026 05:35:14 +0000
Message-ID: <559097.c5692559127@nixpkgs.nixlore.dev>
In-Reply-To: <559097@nixpkgs.nixlore.dev>
References: <559097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559097#issuecomment-5692559127
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to add the following to get it to build and run

```nix
  overrideModAttrs = oldAttrs: {
    nativeBuildInputs = lib.remove npmHooks.npmConfigHook oldAttrs.nativeBuildInputs;
    preBuild = null;
  };

  tags = [
    "production"
    "webkit2_41"
  ];
```

Also, I'm unsure why there was no build for `aarch64-darwin`.
