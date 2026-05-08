From: "Sped0n" <Sped0n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunk: init at 0.16.0
Date: Fri, 08 May 2026 11:36:15 +0000
Message-ID: <517626.rc3208376437@nixpkgs.nixlore.dev>
In-Reply-To: <517626.rc3200770458@nixpkgs.nixlore.dev>
References: <517626@nixpkgs.nixlore.dev> <517626.rc3200770458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517626#discussion_r3208376437
X-GitHub-Login: Sped0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hunk/package.nix b/pkgs/by-name/hu/hunk/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    "aarch64-darwin" = {
> +      url = "https://registry.npmjs.org/hunkdiff-darwin-arm64/-/hunkdiff-darwin-arm64-${version}.tgz";
> +      hash = "sha256-LW+wOmh32a86zulfoTAe2BZgE5MnOC2F6SRrLn/rKLw=";
> +    };
> +  };
> +
> +  src = fetchzip {
> +    inherit (sources.${stdenv.hostPlatform.system}) url hash;

maybe we can use `https://github.com/modem-dev/hunk/releases/download/v${version}/staged-prebuilt-npm-release.tar.gz` instead?

and it can benefit from `nix-update-script` too

```nix
{
  lib,
  stdenv,
  fetchzip,
  autoPatchelfHook,
  nix-update-script,
}:
let
  version = "0.10.0";

  platformPackages = {
    x86_64-linux = "hunkdiff-linux-x64";
    aarch64-linux = "hunkdiff-linux-arm64";
    x86_64-darwin = "hunkdiff-darwin-x64";
    aarch64-darwin = "hunkdiff-darwin-arm64";
  };

  platformPackage = platformPackages.${stdenv.hostPlatform.system};
in
stdenv.mkDerivation {
  pname = "hunk";
  inherit version;

  src = fetchzip {
    url = "https://github.com/modem-dev/hunk/releases/download/v${version}/staged-prebuilt-npm-release.tar.gz";
    hash = "sha256-iPnffb0iZoZiK80fkzPVa2cQZZ6SdKJqE00zstJoihU=";
  };

  strictDeps = true;
  __structuredAttrs = true;

  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];

  dontConfigure = true;
  dontBuild = true;
  dontStrip = true;

  installPhase = ''
    runHook preInstall

    install -Dm755 ${platformPackage}/bin/hunk $out/bin/hunk
    cp -R hunkdiff/skills $out/skills

    runHook postInstall
  '';

  doInstallCheck = true;
  installCheckPhase = ''
    runHook preInstallCheck

    $out/bin/hunk --version | grep -F ${version}
    test -f "$($out/bin/hunk skill path)"

    runHook postInstallCheck
  '';

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Terminal diff viewer for agentic changesets";
    homepage = "https://github.com/modem-dev/hunk";
    changelog = "https://github.com/modem-dev/hunk/releases/tag/v${version}";
    license = lib.licenses.mit;
    mainProgram = "hunk";
    platforms = builtins.attrNames platformPackages;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
  };
}

```
