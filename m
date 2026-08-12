From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prettier: adjust method of loading prettier plugins
Date: Wed, 12 Aug 2026 11:00:17 +0000
Message-ID: <551820.c5265806252@nixpkgs.nixlore.dev>
In-Reply-To: <551820@nixpkgs.nixlore.dev>
References: <551820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551820#issuecomment-5265806252
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@S0AndS0 if you're still facing this issue could you please try out this PR with:

```
prettierPluginJinjaTemplate = pkgs.buildNpmPackage
  rec {
    pname = "prettier-plugin-jinja-template";
    version = "v2.0.0";
    src = pkgs.fetchFromGitHub {
      owner = "davidodenwald";
      repo = pname;
      rev = version;
      hash = "sha256-5xPR305Ux0SFhoBFJ3XdlOY2PqtAqZn1PQAy38HCJss=";
    };
    npmDepsHash = "sha256-dlQkvji36Za86lAt5ds8nphDnu2uA28tNZqZKzt2o5A=";
    dontNpmPrune = true;
  };

prettierWithPlugins = prettier.override { plugins = [ prettierPluginJinjaTemplate ]; };
```

You can use this in a flake with `inputs.nixpkgs.url = "github:06kellyjac/nixos/nixpkgs/feat/prettier/nixpkgs-plugins";`

:slightly_smiling_face:
