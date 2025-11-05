From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torchcrepe: cleanup, add missing torchcodec dependency
Date: Wed, 05 Nov 2025 23:30:12 +0000
Message-ID: <458936.c3494051704@nixpkgs.nixlore.dev>
In-Reply-To: <458936@nixpkgs.nixlore.dev>
References: <458936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458936#issuecomment-3494051704
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> torchcodec is not listed as a dependency? https://github.com/maxrmorrison/torchcrepe/blob/19e2ec3d494c0797a5ff2a11408ec5838fba6681/setup.py#L15

No, but it fails in `torchaudio`. `torchcodec` seems to be an optional dependency of `torchaudio`:
```
        # Import torchcodec here to provide clear error if not available
        try:
            from torchcodec.decoders import AudioDecoder
        except ImportError as e:
>           raise ImportError(
                "TorchCodec is required for load_with_torchcodec. " "Please install torchcodec to use this function."
            ) from e
E           ImportError: TorchCodec is required for load_with_torchcodec. Please install torchcodec to use this function.

/nix/store/85xy60bqj6p0crhvm7kadynk15fyyrrq-python3.13-torchaudio-2.9.0/lib/python3.13/site-packages/torchaudio/_torchcodec.py:84: ImportError
```
