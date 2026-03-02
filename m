From: "MichailiK" <MichailiK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] polymath: init at 1.4.0.7
Date: Mon, 02 Mar 2026 09:57:16 +0000
Message-ID: <495100.r3875133822@nixpkgs.nixlore.dev>
In-Reply-To: <495100@nixpkgs.nixlore.dev>
References: <495100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495100#pullrequestreview-3875133822
X-GitHub-Login: MichailiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there is a binary being shipped in  `opt/polymath/bin/rkdeveloptool_linux`. ideally, instead of using the deb package's binary, this should perhaps symlink to nixpkgs' `rkdeveloptool`? e.g.
```nix
{
  # ...
  rkdeveloptool,
}:
stdenv.mkDerivation rec {
  # ...
  installPhase = ''
    # ...
    rm $out/opt/bin/rkdeveloptool_linux
    ln -s ${lib.getExe rkdeveloptool} $out/opt/bin/rkdeveloptool_linux
  '';
}
```

EDIT: to be fair, theres a fair bunch of other libraries in `/opt/polymath/lib` as well, some of which could be substituted with the nixpkgs equivalents. Though with the proprietary nature of this package, it's probably not worth the effort.
