From: "sid115" <sid115@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: qwen-code
Date: Thu, 24 Jul 2025 22:13:30 +0000
Message-ID: <427851.c3115131890@nixpkgs.nixlore.dev>
In-Reply-To: <427851@nixpkgs.nixlore.dev>
References: <427851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427851#issuecomment-3115131890
X-GitHub-Login: sid115
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave this package a try:

```nix
{
  lib,
  buildNpmPackage,
  fetchFromGitHub,
  fetchNpmDeps,
  nix-update-script,
}:

buildNpmPackage (finalAttrs: {
  pname = "qwen-code";
  version = "unstable-2025-07-24";

  src = fetchFromGitHub {
    owner = "sid115";
    repo = "qwen-code";
    rev = "e082e301bf2e779435237aab56927b204ead5d2e";
    hash = "sha256-qX2ssemIt3Ijl9GxCgurcXg5B5ZC2D6cRjGqD9G8Ksg=";
  };

  npmDeps = fetchNpmDeps {
    inherit (finalAttrs) src;
    hash = "sha256-zzF/9V+g3uxZxCGmIIHplDX8IRd2txbLj9lco+pkkWg=";
  };

  buildPhase = ''
    runHook preBuild

    npm run generate
    npm run bundle

    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin
    cp -r bundle/* $out/
    substituteInPlace $out/gemini.js --replace '/usr/bin/env node' "$(type -p node)"
    ln -s $out/gemini.js $out/bin/qwen-code

    runHook postInstall
  '';

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Qwen-code is a coding agent that lives in digital world";
    homepage = "https://github.com/QwenLM/qwen-code";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ ];
    mainProgram = "qwen-code";
    platforms = lib.platforms.all;
  };
})
```

I use a fork of the repo, because I needed to update `package-lock.json` to fix `npm error code ENOTCACHED`.

Since `qwen-code` has been released a couple of days ago, I would suggest to wait a bit to let the developers fix some stuff. The repository is in a rough state.
