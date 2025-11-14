From: "atagen" <atagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.python-jsonrpc-server: drop"
Date: Fri, 14 Nov 2025 05:28:21 +0000
Message-ID: <461423.rc2525788930@nixpkgs.nixlore.dev>
In-Reply-To: <461423.patch.61598767dbea@nixpkgs.nixlore.dev>
References: <461423@nixpkgs.nixlore.dev> <461423.patch.61598767dbea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461423#discussion_r2525788930
X-GitHub-Login: atagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-jsonrpc-server/default.nix b/pkgs/development/python-modules/python-jsonrpc-server/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    mock
> +    pytest-cov-stub
> +    pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [ "pyls_jsonrpc" ];
> +
> +  meta = with lib; {

`with lib` antipattern; see https://github.com/NixOS/nixpkgs/issues/208242 and https://github.com/NixOS/nixpkgs/pull/443046
