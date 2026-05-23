From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ivpn-service: fix quantum encryption
Date: Sat, 23 May 2026 22:02:01 +0000
Message-ID: <523464.rc3293540066@nixpkgs.nixlore.dev>
In-Reply-To: <523464.patch.8b738b500c51@nixpkgs.nixlore.dev>
References: <523464@nixpkgs.nixlore.dev> <523464.patch.8b738b500c51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523464#discussion_r3293540066
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/iv/ivpn-service/package.nix b/pkgs/by-name/iv/ivpn-service/package.nix

Are you sure this is safe? According to their changelogs, they removed Kyber in 0.12 (nix is on 0.15)

> This will be the last release of liboqs to include Kyber (that is, the NIST Round 3 version of Kyber, prior to its standardization by NIST as ML-KEM in FIPS 203). Applications should switch to ML-KEM (FIPS 203).
- https://github.com/open-quantum-safe/liboqs/releases/tag/0.12.0

And IVPN sets `-DOQS_MINIMAL_BUILD="KEM_kyber_1024;KEM_classic_mceliece_348864;"` by default afaict

I just vendored the old version, though if we can safely avoid that, that'd be nice

Raised a request upstream that they should update: https://github.com/ivpn/desktop-app/issues/527
