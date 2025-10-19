From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-rich-presence-plex: init at version 2.16.0
Date: Sun, 19 Oct 2025 09:08:20 +0000
Message-ID: <444191.c3419477191@nixpkgs.nixlore.dev>
In-Reply-To: <444191@nixpkgs.nixlore.dev>
References: <444191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444191#issuecomment-3419477191
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wanted some clarification since some of your proposals seem to contradict each other. I went with the latter. Please merge, I'm sort of tired of these little things.
> 
> [#444191 (comment)](https://github.com/NixOS/nixpkgs/pull/444191#discussion_r2381392487) [#444191 (comment)](https://github.com/NixOS/nixpkgs/pull/444191#discussion_r2422673031)

Sorry, the GitHub UI is very bad.

What I meant was:
```nix
python3Packages.buildPythonApplication rec {
  pname = "discord-rich-presence-plex";
  version = "2.16.0";
  format = "other";

  src = fetchFromGitHub {
    owner = "phin05";
    repo = "discord-rich-presence-plex";
    tag = "v${version}";
    hash = "sha256-e1r0w72IOEY5XsjANkAHbfPYEf1B8n6KYVLMWFSLs0g=";
  };

  nativeBuildInputs = [
    makeWrapper
  ];
  dontBuild = true;
  dontUseSetuptoolsBuild = true;
  dontUseSetuptoolsCheck = true;

  dependencies = with python3Packages; [
    pillow
    plexapi
    pyyaml
    requests
    websocket-client
  ];

  installPhase = ''
    runHook preInstall

    mkdir -p $out/lib/discord-rich-presence-plex
    cp -r * $out/lib/discord-rich-presence-plex/

    mkdir -p $out/bin
    makeWrapper ${lib.getExe python3} \
      $out/bin/discord-rich-presence-plex \
      --add-flags "$out/lib/discord-rich-presence-plex/main.py" \
      --prefix PYTHONPATH : "$out/lib/discord-rich-presence-plex:$PYTHONPATH" \
      --set DRPP_NO_PIP_INSTALL "true"

    runHook postInstall
  '';

  # This package does not include tests.
  doCheck = false;

  meta = {
     ...
  };
```
