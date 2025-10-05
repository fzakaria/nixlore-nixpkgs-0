From: "dvaerum" <dvaerum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustnet: init at 1.2.0
Date: Sun, 05 Oct 2025 00:34:19 +0000
Message-ID: <445289.c3368632894@nixpkgs.nixlore.dev>
In-Reply-To: <445289@nixpkgs.nixlore.dev>
References: <445289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445289#issuecomment-3368632894
X-GitHub-Login: dvaerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @domcyrus thanks for the suggestion. That is a way one could go, but I really like the idea of reproducibility, and doing what you suggest seems like cheating to me, and I would prefer to go the Nix route 😇

And hopefully someone will drop by with the answer, unless I find it myself first.

Currently I have gotten this far.

```nix
{
  lib,
  stdenv,
  rustPlatform,
  fetchFromGitHub,
  nix-update-script,
  versionCheckHook,

  pkg-config,
  autoconf,

  libpcap,
  libelf,
  zlib,
}:

rustPlatform.buildRustPackage rec {
  pname = "rustnet";
  version = "0.13.0";

  src = fetchFromGitHub {
    owner = "domcyrus";
    repo = "rustnet";
    tag = "v${version}";
    hash = "sha256-GzG3v6Q+0McVcqK17yUnBoxAuR0+WN45us/c0tiB5n8=";
  };

  cargoHash = "sha256-Ye8aslxsNZJOL0GEWfxBT0Jt5jvgq8dojsPzT767QXU=";

  passthru.updateScript = nix-update-script { };

  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];

  env = {
    CARGO_PROFILE_RELEASE_BUILD_OVERRIDE_DEBUG = true;
    RUST_BACKTRACE = "full";
  };

  nativeBuildInputs = [
    pkg-config
    autoconf
  ];
  buildInputs = lib.optionals stdenv.isLinux [
    libpcap
    libelf
    zlib
  ];

  meta = {
    description = "Cross-platform network monitoring terminal UI tool built with Rust";
    homepage = "https://github.com/domcyrus/rustnet";
    changelog = "https://github.com/domcyrus/rustnet/releases/tag/${src.tag}";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ dvaerum ];
    mainProgram = "rustnet";
    platforms = [
      "x86_64-linux"
      "aarch64-linux"
    ];
  };
}
```
