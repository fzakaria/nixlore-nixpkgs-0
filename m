From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Sun, 24 Aug 2025 01:42:13 +0000
Message-ID: <427944.c3217562807@nixpkgs.nixlore.dev>
In-Reply-To: <427944@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#issuecomment-3217562807
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A very quick hack is to put this in rocFFT:
```nix
  postPatch = ''
    substituteInPlace library/src/CMakeLists.txt \
      --replace-fail 'set( ROCFFT_RTC_LINK_LIBS -L''${ROCM_PATH}/lib -lhiprtc -ldl )' \
                     'set( ROCFFT_RTC_LINK_LIBS hip::host )' \
  '';
```
but this is kind of hacky and I want to properly handle the linking.
