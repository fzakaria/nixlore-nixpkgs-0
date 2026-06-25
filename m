From: "mateowoetam" <mateowoetam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgit: init at 1.1.3
Date: Thu, 25 Jun 2026 05:14:03 +0000
Message-ID: <518355.c4796096932@nixpkgs.nixlore.dev>
In-Reply-To: <518355@nixpkgs.nixlore.dev>
References: <518355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518355#issuecomment-4796096932
X-GitHub-Login: mateowoetam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this should probably be updated to the newer version `1.1.3` as of the time of writing this: https://git.symlinx.net/pkgit/
something like this could work but needs some work done because pkgit needs a config file present to work at all:
```
{ lib
, stdenv
, fetchgit
, luajit
, git
, pkg-config
, makeWrapper
}:

stdenv.mkDerivation rec {
  pname = "pkgit";
  version = "1.1.3";

  src = fetchgit {
    url = "https://git.symlinx.net/pkgit/";
    rev = "refs/tags/${version}";
    hash = "sha256-QUM6SGbl8OOeBD6OvXRTAUqrLE7RbJLFSEgwH1f5M8Y="; 
  };

  nativeBuildInputs = [
    pkg-config
    makeWrapper
  ];

  buildInputs = [
    luajit
  ];

  makeFlags = [
    "PREFIX=$(out)"
  ];

  postInstall = ''
    wrapProgram $out/bin/pkgit \
      --prefix PATH : ${lib.makeBinPath [ git ]}
  '';

  meta = with lib; {
    description = "An unconventional, system-agnostic package manager";
    homepage = "https://git.symlinx.net/pkgit/";
    license = licenses.gpl2Plus;
    platforms = platforms.unix;
  };
}
```
