From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uradvd: 0-unstable-2025-08-16 -> r26-1e64364d
Date: Fri, 19 Sep 2025 13:15:04 +0000
Message-ID: <443901.c3312157531@nixpkgs.nixlore.dev>
In-Reply-To: <443901@nixpkgs.nixlore.dev>
References: <443901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443901#issuecomment-3312157531
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Is ok but i think you can change that testers to :

```
{
  stdenv,
  lib,
  fetchFromGitHub,
  git,
  uradvd,
  versionCheckHook,
  nix-update-script,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "uradvd";
  version = "r19-318ed497";

  nativeBuildInputs = [
    git
  ];

  src = fetchFromGitHub {
    deepClone = true;
    owner = "freifunk-gluon";
    repo = "uradvd";
    rev = "318ed497cc847dc19c1a648988f91fc91f89b20f";
    hash = "sha256-Seq07o6dB/Z2RUPD8KPvhYziIFKILS0myAsISkWWPhY=";
  };

  installPhase = ''
    runHook preInstall

    install -D --mode=0755 uradvd -t "$out/bin"

    runHook postInstall
  '';

  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgramArg = "--version";
  doInstallCheck = true;

  passthru = {
    updateScript = nix-update-script { };
  };

  meta = {
    description = "Tiny IPv6 Router Advertisement Daemon";
    homepage = "https://github.com/freifunk-gluon/uradvd";
    license = lib.licenses.bsd2;
    platforms = lib.platforms.linux;
    maintainers = with lib.maintainers; [ aiyion ];
    mainProgram = "uradvd";
  };
})
```

Best Regards
