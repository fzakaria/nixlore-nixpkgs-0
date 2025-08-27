From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: i3ipc (Python)
Date: Wed, 27 Aug 2025 16:06:00 +0000
Message-ID: <437058.c3228825774@nixpkgs.nixlore.dev>
In-Reply-To: <437058@nixpkgs.nixlore.dev>
References: <437058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437058#issuecomment-3228825774
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Krivetochka This worked for me. I put it in `/etc/nixos/overlays/default.nix`.


```
final: prev: {
  . . . you can have other overlays in here as well.
  pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
    (python-final: python-prev: {
    # Workaround for bug #437058
      i3ipc = python-prev.i3ipc.overridePythonAttrs (oldAttrs: {
        doCheck = false;
        checkPhase = ''
          echo "Skipping pytest in Nix build"
        '';
        installCheckPhase = ''
          echo "Skipping install checks in Nix build"
        '';
      });
    })
  ];
}

```

That will skip tests for i3ipc in any Python version, which is I think the simplest way to do it. But that might not suit you if you're running multiple Python versions.

And then in my Nixos configuration, I have

```
  nixpkgs.overlays = [
    (import ./overlays/default.nix)
  ];
```
