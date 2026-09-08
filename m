From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripwire: init at 0.5.0
Date: Tue, 08 Sep 2026 17:36:21 +0000
Message-ID: <560859.c5589291038@nixpkgs.nixlore.dev>
In-Reply-To: <560859@nixpkgs.nixlore.dev>
References: <560859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560859#issuecomment-5589291038
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'm not sure. The first suggestion was disabling ripwire's LTO 

```
    39 +  cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
    40 +    # CMake cannot find the compiler archiver required for LTO on Darwin.
    41 +    (lib.cmakeBool "RIPWIRE_LTO" false)
    42 +  ];
    43 +
```

Seems like its a combination of clang (from darwin stdenv), LTO, and cmake not finding the archiver. I figured the workaround for fixing the archiver finding was better than disabling LTO, but either worked.
