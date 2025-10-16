From: "Rexcrazy804" <Rexcrazy804@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winboat: init at 0.8.7
Date: Thu, 16 Oct 2025 11:06:47 +0000
Message-ID: <451068.rc2435493276@nixpkgs.nixlore.dev>
In-Reply-To: <451068.rc2434797347@nixpkgs.nixlore.dev>
References: <451068@nixpkgs.nixlore.dev> <451068.rc2434797347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451068#discussion_r2435493276
X-GitHub-Login: Rexcrazy804
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/winboat/package.nix b/pkgs/by-name/wi/winboat/package.nix

the executable built using pkgsCross.mingwW64 fails to be executed by winboat inside the windows10 vm I tested. This is the drv I've used

```nix
{
  lib,
  buildGoModule,
  winboat,
}:
buildGoModule (final: {
  inherit (winboat) version src;
  modRoot = "guest_server";
  pname = "winboat-guest-server";
  vendorHash = "sha256-JglpTv1hkqxmcbD8xmG80Sukul5hzGyyANfe+GeKzQ4=";

  env = {
    GOOS = "windows";
    GOARCH = "amd64";
    PACKAGE = "winboat-server";
  };

  preBuild = ''
    export BUILD_TIMESTAMP=$(date --utc --date=@$SOURCE_DATE_EPOCH "+%Y-%m-%dT%H:%M:%S")
    ldflags+=" -X main.BuildTimestamp=''${BUILD_TIMESTAMP}"
  '';

  ldflags = [
    "-X in.Version=${final.version}"
    "-X main.CommitHash=${final.src.rev}"
  ];

  meta = {
    mainProgram = "winboat-server.exe";
    description = "Guest server for winboat";
    homepage = "https://github.com/TibixDev/winboat";
    changelog = "https://github.com/TibixDev/winboat/releases/tag/v${final.version}";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [
      rexies
      ppom
    ];
    platforms = ["x86_64-windows"];
  };
})
```
