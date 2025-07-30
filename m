From: "devvythelopper" <devvythelopper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to add a python package 25.05
Date: Wed, 30 Jul 2025 13:54:19 +0000
Message-ID: <429300.c3136458280@nixpkgs.nixlore.dev>
In-Reply-To: <429300@nixpkgs.nixlore.dev>
References: <429300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429300#issuecomment-3136458280
X-GitHub-Login: devvythelopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I know about that learning curve. I know and use the nix programming language since 5 years now. Since nix is such a black hole for eating time, and since I have other things to do, I really don't have much time to follow the PRs. Besides the black line there in your picture seems to straighten out. That's not true at all, it would neet to keep raising, for the ecosystem is constantly changing.

Usually I just go through the nixpkgs code and copy and paste until what I need works. But in this case, I cannot seem to find it. My original question I suppose was not clear enough.

How can I create a nixpkgs overlay, which will allow me to reference my python package like I would reference any other python package that is already within the nix package collection in my configuration.nix?

I managed to get my package into `pkgs.kpyutils` using a nixpkgs overlay, but I cannot add it to the python packages within nix. That is when I call `python3Packages.callPackage` for another packages that requires it, then python3Packages.callPackage does not seem to know how to reference my package. I've tried the following:

```
{pkgs, ...}: {
  nixpkgs.overlays = [
    (final: prev: let
    

      kpyutils = prev.python3Packages.callPackage ./python-package.nix {};

    in
    {
      python3Packages = prev.python3Packages // {
        kpyutils = kpyutils;
      };
      pythonPackages = prev.pythonPackages // {
        kpyutils = kpyutils;
      };
      python = prev.python // {
        kpyutils = kpyutils;
      };
      python3 = prev.python3 // {
        kpyutils = kpyutils;
      };
    })
  ];

}
```

And I only get the error:

`"Function called without required argument "kpyutils"`

because apparently this is not the way to do it. It worked when I could still use the python3Packages alias to access my package before 25.05 but that was apparently a bug in itself.
