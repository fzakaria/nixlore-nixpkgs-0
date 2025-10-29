From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] djv: 2.0.8-unstable-2021-07-31 -> 3.1.1
Date: Wed, 29 Oct 2025 16:13:16 +0000
Message-ID: <455551.c3462513397@nixpkgs.nixlore.dev>
In-Reply-To: <455551@nixpkgs.nixlore.dev>
References: <455551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455551#issuecomment-3462513397
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Good job this look good to me.
But you can rebase your PR ?
Also you have try djv ?

Also can you change for tlrender :

```
 # doCheck = enableTests;
  #
  # nativeCheckInputs = lib.optionals (enableTests && stdenv.isLinux) [
  #   xorg.xvfb-run
  # ];
  #
  # checkPhase = lib.optionalString enableTests ''
  #   runHook preCheck
  #
  #   cd feather-tk/src/feather-tk-build
  #   ${if stdenv.isLinux then "xvfb-run" else ""} ctest --verbose -C Release
  #
  #   runHook postCheck
  # '';
  ```

@GaetanLepage can you make a review when you have time ?

Best Regards
