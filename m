From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Linux Kernel 6.16
Date: Sun, 03 Aug 2025 18:31:12 +0000
Message-ID: <429888.c3148619602@nixpkgs.nixlore.dev>
In-Reply-To: <429888@nixpkgs.nixlore.dev>
References: <429888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429888#issuecomment-3148619602
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I found that overriding the nativeBuildInputs and the postPatch hooks fixes the error and installs the package correctly.

Thanks!  Using your approach I was able to create the following, which works without an overlay:
```nix
  environment.systemPackages =
    (with pkgs; [
      (linux-manual.overrideAttrs {
        nativeBuildInputs = with pkgs; [
          perl
          python3
        ];
        postPatch = ''
          chmod +x scripts/kernel-doc.py scripts/split-man.pl
          patchShebangs --build \
            scripts/kernel-doc.py \
            scripts/split-man.pl
        '';
      })
```
