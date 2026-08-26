From: "rajil" <rajil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bulwark: init at 1.9.0, nixos/bulwark: init, nixos/tests/bulwark: add bulwark test
Date: Wed, 26 Aug 2026 23:02:06 +0000
Message-ID: <504200.c5432101259@nixpkgs.nixlore.dev>
In-Reply-To: <504200@nixpkgs.nixlore.dev>
References: <504200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504200#issuecomment-5432101259
X-GitHub-Login: rajil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Cameo007 I tried to compile the 1.9.1 patch with the plugins but there were some hash errors. LLM fixed it for me. Maybe you can figure out what needs to change by looking at this,

```
{
  config,
  lib,
  pkgs,
  inputs,
  ...
}: let
  
  pkgs-bulwark = import inputs.nixpkgs-bulwark {system = pkgs.system;};
  
  bulwark-fixed = let
    correctSrc = pkgs.fetchFromGitHub {
      owner = "bulwarkmail";
      repo = "webmail";
      tag = "1.9.1";
      hash = "sha256-1hwrx2tyQU28GVR8EZYu19r67I5FyNSh9QnhiD9TGWE=";
      leaveDotGit = true;
      postFetch = ''
        cd "$out"
        git rev-parse --short HEAD > $out/COMMIT
        find "$out" -name .git -print0 | xargs -0 rm -rf
      '';
    };
  in
    pkgs-bulwark.bulwark.overrideAttrs (_: {
      src = correctSrc;
      npmDeps = pkgs-bulwark.fetchNpmDeps {
        src = correctSrc;
        name = "bulwark-1.9.1-npm-deps";
        hash = "sha256-VUIOqAm0DmwUr616befkRxGR19Sw6fWw/W15puu6Klo=";
      };
    });

  # The expression in 2d61e58 has version = "1.0.2" but the hash corresponds
  # to v1.1.0 (version string bug). Override to use the correct tag so the
  # fetch succeeds.
  pgp-true-end-to-end-fixed = pkgs-bulwark.bulwark-plugins.pgp-true-end-to-end.overrideAttrs (_: {
    version = "1.1.0";
    src = pkgs.fetchFromGitHub {
      owner = "paulhenry46";
      repo = "pgp-plugin";
      tag = "1.1.0";
      hash = "sha256-fWURa5Xr1mXHUIgX3g4zWig1ZyhLjbsKbQDJpsIsGv4=";
    };
  });
in {
  services.bulwark = {
    enable = true;

    package = bulwark-fixed;

    port = 3000;
    # Bind only to loopback; nginx proxies inbound HTTPS.
    hostname = "127.0.0.1";

    settings = {
      jmapServerUrl = "https://mail.blah.com";

      sessionSecretFile = config.sops.secrets."bulwark/session-secret".path;
      stalwartFeaturesEnabled = true;

      logLevel = "info";
      logFormat = "text";
      
    };
    
  };

  
  sops.secrets."bulwark/session-secret" = {
    owner = config.users.users.bulwark.name;
  };

  systemd.services.bulwark.environment = {
    NEXT_PUBLIC_LOCALE_PREFIX = "always";
    OAUTH_CLIENT_ID = "bulwark";
    OAUTH_ISSUER_URL = "https://mail.blah.com";
  };

  

  services.bulwark.plugins = with pkgs-bulwark.bulwark-plugins; [
    {
      package = pgp-true-end-to-end-fixed;
    }
    {
      package = spam-score;
      forceEnabled = true;
    }
  ];

  
}
```
