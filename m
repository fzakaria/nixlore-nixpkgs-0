From: "denisfalqueto" <denisfalqueto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: fix build failure with Qt 6.10
Date: Thu, 23 Oct 2025 13:55:24 +0000
Message-ID: <454758.c3437169511@nixpkgs.nixlore.dev>
In-Reply-To: <454758@nixpkgs.nixlore.dev>
References: <454758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454758#issuecomment-3437169511
X-GitHub-Login: denisfalqueto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, now It builds fine with the following change in nixpkgs/pkgs/by-name/mu/musescore/package.nix:

```nix
  patches = [
    (
      # This PR is on master but not on 4.6.x yet
      fetchpatch2 {
        url = "https://patch-diff.githubusercontent.com/raw/musescore/MuseScore/pull/30422.patch";
        hash = "sha256-5v8CJfKC8RO9gzDfx0RjNkVElbIz9nmm8oPeN2o+NGA=";
      }
    )
    (
      # This PR fixes problems introduced in QT 6.10. It's not merged in Musescore yet.
      fetchpatch2 {
        url = "https://patch-diff.githubusercontent.com/raw/musescore/MuseScore/pull/30691.patch";
        hash = "sha256-MfHLFQbgvgNTd5G3mxCMlS7bF8LrNWMLZUQ+A21l/RM=";
      }
    )
  ];
```
