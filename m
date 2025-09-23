From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scooby: 0.10.1 -> 0.10.2
Date: Tue, 23 Sep 2025 06:34:13 +0000
Message-ID: <445345.r3256452860@nixpkgs.nixlore.dev>
In-Reply-To: <445345@nixpkgs.nixlore.dev>
References: <445345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445345#pullrequestreview-3256452860
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Pretty nice tool. Works as intended:

```shellSession
$ nix-shell -I nixpkgs=./. -p "python3.withPackages (ps: with ps; [ scooby numpy matplotlib pytest ])"
$ python
Python 3.13.7 (main, Aug 14 2025, 11:12:11) [GCC 14.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import scooby
>>> scooby.Report()

--------------------------------------------------------------------------------
  Date: Tue Sep 23 06:32:47 2025 UTC

                OS : Linux (NixOS 25.05)
            CPU(s) : 16
           Machine : x86_64
      Architecture : 64bit
       Environment : Python

  Python 3.13.7 (main, Aug 14 2025, 11:12:11) [GCC 14.3.0]

             numpy : 2.3.2
        matplotlib : 3.10.5
            scooby : 0.10.2
--------------------------------------------------------------------------------
>>> 
>>> scooby.AutoReport('pytest')

--------------------------------------------------------------------------------
  Date: Tue Sep 23 06:33:12 2025 UTC

                OS : Linux (NixOS 25.05)
            CPU(s) : 16
           Machine : x86_64
      Architecture : 64bit
       Environment : Python

  Python 3.13.7 (main, Aug 14 2025, 11:12:11) [GCC 14.3.0]

            pytest : 8.4.1
          colorama : Module not found
    exceptiongroup : Module not found
         iniconfig : 2.1.0
         packaging : 25.0
            pluggy : 1.6.0
          pygments : 2.19.2
             tomli : Module not found
       argcomplete : Module not found
             attrs : Module not found
        hypothesis : Module not found
              mock : Module not found
          requests : Module not found
        setuptools : Module not found
         xmlschema : Module not found
--------------------------------------------------------------------------------
>>> 
```

Reviewed-by: eljamm <eljamm@users.noreply.github.com>
