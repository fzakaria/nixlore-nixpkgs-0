From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snell: add updateScript
Date: Sun, 18 Jan 2026 06:21:03 +0000
Message-ID: <479289.c3764968117@nixpkgs.nixlore.dev>
In-Reply-To: <479289@nixpkgs.nixlore.dev>
References: <479289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479289#issuecomment-3764968117
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{
  lib,
  stdenv,
  fetchurl,
  unzip,
  upx,
  autoPatchelfHook,
  curl,
  gnugrep,
  gnused,
  coreutils,
  nix-update,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "snell-server";
  version = "5.0.1";

  src =
    let
      selectSystem =
        attrs:
        attrs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
      arch = selectSystem {
        aarch64-linux = "aarch64";
        x86_64-linux = "amd64";
      };
    in
    fetchurl {
      url = "https://dl.nssurge.com/snell/snell-server-v${finalAttrs.version}-linux-${arch}.zip";
      hash = selectSystem {
        aarch64-linux = "sha256-LxeL9axGjOGhMEVO+kCgYD+75OR+zEiAqYn0q8f4JM8=";
        x86_64-linux = "sha256-m+ocK541tzsxY0hWwE0Yw5MHK55dzeajJ4HYuPkIxTk=";
      };
    };

  nativeBuildInputs = [
    unzip
    upx
    autoPatchelfHook
  ];

  buildInputs = [
    (lib.getLib stdenv.cc.cc)
  ];

  unpackPhase = ''
    runHook preUnpack

    unzip $src
    upx -d snell-server

    runHook postUnpack
  '';

  installPhase = ''
    runHook preInstall

    install -Dm755 snell-server $out/bin/snell-server

    runHook postInstall
  '';

  passthru.updateScript = writeShellScript "update-snell-server" ''
    latestVersion=$(${lib.getExe curl} --fail --silent https://kb.nssurge.com/surge-knowledge-base/release-notes/snell | ${lib.getExe gnugrep} --only-matching --extended-regexp 'snell-server-v[0-9]+\.[0-9]+\.[0-9]+' | ${lib.getExe gnused} 's/snell-server-v//' | ${lib.getExe' coreutils "sort"} --version-sort | ${lib.getExe' coreutils "tail"} --lines=1)
    if [[ "$latestVersion" == "$UPDATE_NIX_OLD_VERSION" ]]; then exit 0; fi
    ${lib.getExe nix-update} pkgsCross.gnu64.snell --version "$latestVersion"
    ${lib.getExe nix-update} pkgsCross.aarch64-multiplatform.snell --version skip
  '';

  meta = {
    description = "Lean encrypted proxy protocol";
    homepage = "https://kb.nssurge.com/surge-knowledge-base/release-notes/snell";
    license = lib.licenses.unfree;
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    platforms = [
      "aarch64-linux"
      "x86_64-linux"
    ];
    maintainers = with lib.maintainers; [
      mlyxshi
    ];
    mainProgram = "snell-server";
  };
})

```
