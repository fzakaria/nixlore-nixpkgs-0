From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radio-active: init at 2.9.1
Date: Tue, 09 Sep 2025 04:56:12 +0000
Message-ID: <441029.c3268868776@nixpkgs.nixlore.dev>
In-Reply-To: <441029@nixpkgs.nixlore.dev>
References: <441029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441029#issuecomment-3268868776
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{
  lib,
  python3Packages,
  fetchPypi,
  ffmpeg,
}:

let
  ## https://github.com/deep5050/radio-active/blob/main/requirements.txt
  pyradios_1-0-2 = python3Packages.pyradios.overrideAttrs (
    finalAttrs: previousAttrs:
    let
      version = "1.0.2";
    in
    {
      inherit version;

      src = previousAttrs.src.override {
        inherit version;
        hash = "sha256-O30ExmvWu4spwDytFVPWGjR8w3XSTaWd2Z0LGQibq9g=";
      };
    }
  );

  zenlog =
    let
      pname = "zenlog";
      version = "1.1";
    in
    python3Packages.buildPythonPackage {
      inherit pname version;
      pyproject = true;

      src = fetchPypi {
        inherit pname version;
        hash = "sha256-g0YKhfpySbgAfANoGmoLV1zm/gRDSTidPT1D9Y1Gh94=";
      };

      build-system = with python3Packages; [ setuptools ];

      dependencies = with python3Packages; [ colorlog ];

      meta = {
        description = "Python script logging for the lazy";
        homepage = "https://github.com/ManufacturaInd/python-zenlog";
        changelog = "https://github.com/ManufacturaInd/python-zenlog/releases/tag/v${version}";
        license = lib.licenses.gpl3Only;
      };
    };

  pname = "radio-active";
  version = "2.9.1";
in
python3Packages.buildPythonApplication {
  inherit pname version;
  pyproject = true;

  src = fetchPypi {
    inherit pname version;
    hash = "sha256-ABdnGKauuwxMxVHEMIF7VwxTxcriUqs1XRwB1FYcYJY=";
  };

  postPatch = ''
    substituteInPlace radioactive/recorder.py \
      --replace-fail '"ffmpeg",' '"${lib.getExe ffmpeg}",'
  '';

  build-system = with python3Packages; [ setuptools ];

  dependencies = with python3Packages; [
    requests
    urllib3
    psutil
    pyradios_1-0-2
    zenlog
    requests-cache
    rich
    pick
  ];

  meta = {
    description = "Play any radios from around the globe right from the terminal";
    homepage = "https://www.radio-browser.info/";
    changelog = "https://github.com/deep5050/radio-active/releases/tag/v${version}";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ S0AndS0 ];
  };
}
```
