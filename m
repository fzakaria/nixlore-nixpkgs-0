From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripwire: init at 0.5.0
Date: Tue, 08 Sep 2026 16:51:27 +0000
Message-ID: <560859.c5588741827@nixpkgs.nixlore.dev>
In-Reply-To: <560859@nixpkgs.nixlore.dev>
References: <560859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560859#issuecomment-5588741827
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to fix darwin, assisted by gpt-6-astra

```
  preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
    prependToVar cmakeFlags "-DCMAKE_C_COMPILER_AR=$(command -v $AR)"
    prependToVar cmakeFlags "-DCMAKE_C_COMPILER_RANLIB=$(command -v $RANLIB)"
  '';
```
