From: "mcsimw" <mcsimw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fooyin
Date: Wed, 10 Dec 2025 23:31:45 +0000
Message-ID: <467288.c3639371109@nixpkgs.nixlore.dev>
In-Reply-To: <467288@nixpkgs.nixlore.dev>
References: <467288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467288#issuecomment-3639371109
X-GitHub-Login: mcsimw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be a fine temporary fix

```nix
environment.systemPackages = [
  (pkgs.fooyin.overrideAttrs {
    postPatch = ''
      substituteInPlace src/utils/starrating.cpp \
        --replace-fail '.arg(alignment);' '.arg(alignment.toInt());'
    '';
  })
];
```
