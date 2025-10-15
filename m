From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.pytest: don't wrap binaries"
Date: Wed, 15 Oct 2025 17:19:32 +0000
Message-ID: <451506.c3407500506@nixpkgs.nixlore.dev>
In-Reply-To: <451506@nixpkgs.nixlore.dev>
References: <451506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451506#issuecomment-3407500506
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meantime, I'm using this overlay in NixOS to build musl/llvm systems

```nix
{
  nixpkgs.overlays = [
    (self: super: {
      python3 = super.python3.override {
        packageOverrides = pyfinal: pyprev: {
          pytest = pyprev.pytest.overrideAttrs {
            dontWrapPythonPrograms = false;
          };
        };
      };
    })
  ];
}
```
