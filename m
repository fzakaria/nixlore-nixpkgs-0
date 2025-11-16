From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby: re-enable yjit, and fix, on cross
Date: Sun, 16 Nov 2025 09:06:41 +0000
Message-ID: <461684.rc2531765081@nixpkgs.nixlore.dev>
In-Reply-To: <461684.patch.c286dcb01729@nixpkgs.nixlore.dev>
References: <461684@nixpkgs.nixlore.dev> <461684.patch.c286dcb01729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461684#discussion_r2531765081
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -181,6 +174,13 @@ let
>            ];
>            propagatedBuildInputs = op jemallocSupport jemalloc;
>  
> +          env = lib.optionalAttrs (stdenv.hostPlatform != stdenv.buildPlatform && yjitSupport) {

i think this is cause of mass rebuild, can it be split ? if not, this should go to staging
