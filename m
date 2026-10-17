From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: drop mbedtls
Date: Sat, 17 Oct 2026 09:06:41 +0000
Message-ID: <574931.c6232098926@nixpkgs.nixlore.dev>
In-Reply-To: <574931@nixpkgs.nixlore.dev>
References: <574931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574931#issuecomment-6232098926
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`linphonePackages.bc-mbedtls` is a fork of `mbedtls` living on the [linphone gitlab](https://gitlab.linphone.org/BC/public/external/mbedtls). The nix package was [added 2025-10-15](https://github.com/NixOS/nixpkgs/pull/452342), then got a [build fix for gcc 15](https://github.com/NixOS/nixpkgs/pull/469607) two months later, and is [entirely unmaintained since](https://github.com/NixOS/nixpkgs/commits/nixos-unstable/pkgs/applications/networking/instant-messengers/linphone/bc-mbedtls/default.nix). We have an unstable version from [August 2025, based on mbedtls 3.6.1](https://github.com/NixOS/nixpkgs/blob/55bfb4d7437bd4e09ab7cba58a43bd68eb310044/pkgs/applications/networking/instant-messengers/linphone/bc-mbedtls/default.nix#L18). The upstream fork repo has since seen [3 whole commits](https://gitlab.linphone.org/BC/public/external/mbedtls/-/commits/bc/?ref_type=HEADS). There have been [quite a few CVEs](https://nvd.nist.gov/vuln/search?cpeFilterMode=cpe&cpeName=cpe:2.3:a:arm:mbed_tls:3.6.1:*:*:*:*:*:*:*) since.

It is a disaster and should probably get `knownVulnerabilities` asap.
