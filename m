From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uvloop: fix riscv64-linux build
Date: Thu, 11 Jun 2026 16:12:06 +0000
Message-ID: <530770.rc3397440517@nixpkgs.nixlore.dev>
In-Reply-To: <530770.patch.ceaec6fa9782@nixpkgs.nixlore.dev>
References: <530770@nixpkgs.nixlore.dev> <530770.patch.ceaec6fa9782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530770#discussion_r3397440517
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uvloop/default.nix b/pkgs/development/python-modules/uvloop/default.nix
> @@ -78,6 +78,13 @@ buildPythonPackage rec {
> [...]
>      "tests/test_context.py::Test_UV_Context::test_create_ssl_server_manual_connection_lost"
> +  ]
> +  ++ lib.optionals (stdenv.hostPlatform.isRiscV64) [
> +    # SSL record layer failures & ConnectionResetError
> +    "tests/test_tcp.py::Test_UV_TCPSSL"
> +    "tests/test_tcp.py::Test_AIO_TCPSSL"
> +    "tests/test_unix.py::Test_UV_UnixSSL"
> +    "tests/test_unix.py::Test_AIO_UnixSSL"

Nit: sort alphabetically
