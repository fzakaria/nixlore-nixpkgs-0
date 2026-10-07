From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio: modernize, simplify, and remove unused dependency
Date: Wed, 07 Oct 2026 21:47:49 +0000
Message-ID: <571327.rc4212340940@nixpkgs.nixlore.dev>
In-Reply-To: <571327.patch.c72983ba1c29@nixpkgs.nixlore.dev>
References: <571327@nixpkgs.nixlore.dev> <571327.patch.c72983ba1c29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571327#discussion_r4212340940
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
> @@ -27,13 +27,10 @@
>    SDL,
>    gsl,
>    soapysdr,
> -  libsodium,

I'd still be much more satisfied if this cleanup commit would be split to a separate commit per removal. I asked `@claude` to generate a list of these commits:

##### gnuradio: drop six

Upstream removed every use of six before 3.9.0.0, including the CMake check for it:

- https://github.com/gnuradio/gnuradio/commit/671b785c3b09769234c43476ae50e3a1ca75df4a
- https://github.com/gnuradio/gnuradio/commit/92c770f19f1bc8f42c57be2483a697195cce9f22

##### gnuradio: drop setuptools from gr-modtool

It was needed for pkg_resources. Since 3.10.11.0, modtool uses importlib.metadata and falls back to pkg_resources only on Python < 3.8:

- https://github.com/gnuradio/gnuradio/commit/2996846b6f8206baf584eccc208cf3e828925f11
- https://github.com/gnuradio/gnuradio/commit/8cd6dcd1d3e4985fc04163e50bf755766df7e85d

##### gnuradio: drop click-plugins from gr-modtool

Upstream removed it in 3.10.11.0:

https://github.com/gnuradio/gnuradio/commit/ed33469d0f91c5d29224c2f64865f33889aaf00c

##### gnuradio: drop icu

- It was added in 7690f9a312e49e56b6df443169e5bf2ea420e0a7 to work around a Boost 1.7x build failure when gr-qtgui is disabled. With boost 1.8x being the default, this workaround is for sure no longer needed

##### gnuradio: drop libsodium from gr-wavelet

gnuradio has never referenced libsodium anywhere in its history. gr-wavelet only needs gsl.

##### gnuradio: move libad9361 from gr-pdu to gr-iio

In 1794554a9aa7dccc6a1b42b50402cb88c10c1d7d, `libiio` and `libad9361` were attached to `gr-pdu` by mistake. `gr-pdu` never used either of them. `libad9361` is a sub-component of `gr-iio`:

https://github.com/gnuradio/gnuradio/commit/6975657efcfe691e2350ad4bfa8f7026bbd9efa2
