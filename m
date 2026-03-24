From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliamp: 1.21.5 -> 1.25.0, add update script
Date: Tue, 24 Mar 2026 07:56:03 +0000
Message-ID: <502915.rc2979697386@nixpkgs.nixlore.dev>
In-Reply-To: <502915.patch.6b830ce0b01d@nixpkgs.nixlore.dev>
References: <502915@nixpkgs.nixlore.dev> <502915.patch.6b830ce0b01d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502915#discussion_r2979697386
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cliamp/package.nix b/pkgs/by-name/cl/cliamp/package.nix

There is an opportunity to fix the darwin build here, note that this needs `stdenv` in the input list (see above)

```suggestion
  buildInputs = [
    libogg
    libvorbis
    flac
  ]
  ++ lib.optionals stdenv.hostPlatform.isLinux [
    alsa-lib
  ];
```
