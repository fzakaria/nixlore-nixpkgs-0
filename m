From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kr106: init to 2.5.13
Date: Tue, 16 Jun 2026 08:04:26 +0000
Message-ID: <532108.c4716291373@nixpkgs.nixlore.dev>
In-Reply-To: <532108@nixpkgs.nixlore.dev>
References: <532108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532108#issuecomment-4716291373
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, @crop2000 

You have miss that for fix issue.

```
  cmakeFlags = [
    (lib.cmakeBool "KR106_COPY_AFTER_BUILD" false)
  ];

  # JUCE dlopen's these at runtime, crashes without them
  env.NIX_LDFLAGS = toString [
    "-lX11"
    "-lXext"
    "-lXcursor"
    "-lXinerama"
    "-lXrandr"
  ];
```

Best Regards
