From: "aorith" <aorith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] silverbullet-cli: init at 2.6.1
Date: Fri, 17 Apr 2026 17:09:10 +0000
Message-ID: <510825.c4269899941@nixpkgs.nixlore.dev>
In-Reply-To: <510825@nixpkgs.nixlore.dev>
References: <510825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510825#issuecomment-4269899941
X-GitHub-Login: aorith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I think that this CLI tool can be packaged directly from sources (and probably silverbullet itself too now that they dropped Deno 2, I hope ...).

  Example with buildgoModule:
```nix
{
  lib,
  buildGoModule,
  fetchFromGitHub,
}:
buildGoModule (finalAttrs: {
  pname = "silverbullet-cli";
  version = "2.6.1";

  src = fetchFromGitHub {
    owner = "silverbulletmd";
    repo = "silverbullet";
    rev = "${finalAttrs.version}";
    hash = "sha256-vHRLOYsFsQjpDu3mlbJxWq+P07JnHdO54myFb2Rm18s=";
  };

  vendorHash = "sha256-SvMPyJbSVrj+lwXrNh2WEYNI41oqlzchFxCtXvIl4/4=";
  subPackages = [ "cmd/cli" ];

  env.CGO_ENABLED = 0;

  ldflags = [
    "-X main.version=${finalAttrs.version}"
  ];

  postInstall = ''
    mv $out/bin/cli $out/bin/silverbullet-cli
  '';

  meta = {
    changelog = "https://github.com/silverbulletmd/silverbullet/blob/${finalAttrs.version}/website/CHANGELOG.md";
    description = "CLI for SilverBullet, an open-source, self-hosted, offline-capable Personal Knowledge Management (PKM) web application";
    homepage = "https://silverbullet.md";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [
      aorith
      gleber
    ];
    mainProgram = "silverbullet-cli";
    platforms = builtins.attrNames finalAttrs.passthru.sources;
  };
})
```
What do you think?
