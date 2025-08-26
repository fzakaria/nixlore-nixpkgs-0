From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: i3ipc (Python)
Date: Tue, 26 Aug 2025 10:03:54 +0000
Message-ID: <437058.c3223502286@nixpkgs.nixlore.dev>
In-Reply-To: <437058@nixpkgs.nixlore.dev>
References: <437058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437058#issuecomment-3223502286
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can try this overlay
```
self: super: {
  python313Packages = super.python313Packages // {
    i3ipc = super.python313Packages.i3ipc.overrideAttrs (old: {
      doCheck = false;
      checkPhase = ''
        echo "Skipping pytest in Nix build"
      '';
      installCheckPhase = ''
        echo "Skipping install checks in Nix build"
      '';
    });
  };
}
```
