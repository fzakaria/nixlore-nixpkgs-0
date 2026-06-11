From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uvloop: fix riscv64-linux build
Date: Thu, 11 Jun 2026 17:43:00 +0000
Message-ID: <530770.rc3397954611@nixpkgs.nixlore.dev>
In-Reply-To: <530770.rc3397441158@nixpkgs.nixlore.dev>
References: <530770@nixpkgs.nixlore.dev> <530770.rc3397441158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530770#discussion_r3397954611
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uvloop/default.nix b/pkgs/development/python-modules/uvloop/default.nix
> @@ -78,6 +78,13 @@ buildPythonPackage rec {
>      "tests/test_fs_event.py::Test_UV_FS_EVENT_RENAME::test_fs_event_rename"
>      # Broken: https://github.com/NixOS/nixpkgs/issues/160904
>      "tests/test_context.py::Test_UV_Context::test_create_ssl_server_manual_connection_lost"
> +  ]
> +  ++ lib.optionals (stdenv.hostPlatform.isRiscV64) [

Hi,

Question is ok if change darwin too :
`lib.optionals (stdenv.hostPlatform.isDarwin)` to `lib.optionals stdenv.hostPlatform.isDarwin` ?

Best Regards
