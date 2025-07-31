From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: ripe-atlas-software-probe
Date: Thu, 31 Jul 2025 15:30:35 +0000
Message-ID: <429873.c3140416214@nixpkgs.nixlore.dev>
In-Reply-To: <429873@nixpkgs.nixlore.dev>
References: <429873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429873#issuecomment-3140416214
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Below is a naive attempt on packaging ripe-atlas-software-probe but it didn't work too well. If I'm not wrong, all the C code in the repo are just vendoring busybox, and I think it's possible to replace them with nixpkgs's busybox. Eventually, it'd be great to have this packaged and make get a module ready :)


```nix
{ lib
, stdenv
, fetchFromGitHub
, autoreconfHook
, openssl
, pkg-config
, withUser ? "ripe-atlas"
, withGroup ? "ripe-atlas"
, withMeasurementUser ? "ripe-atlas-measurement"
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "ripe-atlas-software-probe";
  version = "5110";

  src = fetchFromGitHub {
    owner = "ripe-ncc";
    repo = "ripe-atlas-software-probe";
    tag = finalAttrs.version;
    hash = "sha256-PH4mdz7OGYpS5KwXVbH7PV+DI3y8MG7uzXXMKnGrJ24=";
  };

  nativeBuildInputs = [ autoreconfHook pkg-config ];

  buildInputs = [ openssl ];

  env.NIX_CFLAGS_COMPILE = lib.toString [
    "-Wno-error=format-security"
    "-Wno-error=implicit-function-declaration"
  ];

  configureFlags = [
    "--enable-systemd"
    "--disable-chown"
    "--disable-setcap-install"
    "--prefix=${lib.placeholder "out"}"
    "--libdir=${lib.placeholder "out"}/lib"
    "--sysconfdir=${lib.placeholder "out"}/etc"
    "--localstatedir=${lib.placeholder "out"}/var"
    "--runstatedir=/run"
    "--with-user=${withUser}"
    "--with-group=${withGroup}"
    "--with-measurement-user=${withMeasurementUser}"
  ];

  preBuild = ''
    sed -i '/install-exec-local:/,/^$/d' Makefile
  '';

  meta = {
    broken = true;
    platforms = lib.platforms.linux;
  };
})
```
