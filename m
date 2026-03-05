From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] searchix: init at 0.4.4
Date: Thu, 05 Mar 2026 13:14:23 +0000
Message-ID: <496233.c4004981353@nixpkgs.nixlore.dev>
In-Reply-To: <496233@nixpkgs.nixlore.dev>
References: <496233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496233#issuecomment-4004981353
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Here's what I would have done to package it : @airone01 
Any other advice ? @GaetanLepage 

Best Regards

```
{
  lib,
  buildGoModule,
  fetchFromGitea,
  fetchFromGitHub,
  versionCheckHook,
  nix-update-script,
}:

let
  simpleCss = fetchFromGitHub {
    owner = "kevquirk";
    repo = "simple.css";
    rev = "ba4af949057d489331759e0118de596222e0f5b7";
    hash = "sha256-rihjNW1gf0k7DI8x+vaFUR4ehI3gXDV9zWV3DGSg4y8=";
  };
in

buildGoModule (finalAttrs: {
  pname = "searchix";
  version = "0.4.4";

  src = fetchFromGitea {
    domain = "codeberg.org";
    owner = "alinnow";
    repo = "searchix";
    tag = "v0.4.4";
    hash = "sha256-R8/iR8QoeUwNQCFkr+JtoPq/iKkJRIe8dsbvGfFqinE=";
  };

  vendorHash = "sha256-yfcQgy4cQFRvtsyLHLojnJaWhle1ZR3unmaFQj8ljuw=";

  subPackages = [ "cmd/searchix-web" ];

  tags = [ "embed" ];

  ldflags = [
    "-s"
    "-X alin.ovh/searchix/internal/config.Version=${finalAttrs.version}"
  ];

  preBuild = ''
    rm -f frontend/static/base.css
    cp -a ${simpleCss}/simple.css frontend/static/base.css
  '';

  postInstall = ''
    $out/bin/searchix-web generate-error-page --outdir $out/lib/searchix/
  '';

  nativeInstallCheckInputs = [
      versionCheckHook
    ];
    versionCheckProgramArg = "version";
    doInstallCheck = true;

    passthru = {
      updateScript = nix-update-script { };
    };

  meta = {
    description = "Search tool for options and packages in the NixOS ecosystem";
    homepage = "https://codeberg.org/alinnow/searchix";
    changelog = "https://codeberg.org/alinnow/searchix/raw/tag/v${finalAttrs.version}/CHANGELOG.md";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ airone01 ];
    mainProgram = "searchix-web";
  };
})
```
