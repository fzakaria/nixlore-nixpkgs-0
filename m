From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electrum: fix building, update 4.6.0 -> 4.6.2
Date: Sat, 01 Nov 2025 23:39:03 +0000
Message-ID: <456881.rc2484006287@nixpkgs.nixlore.dev>
In-Reply-To: <456881.rc2483810976@nixpkgs.nixlore.dev>
References: <456881@nixpkgs.nixlore.dev> <456881.rc2483810976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456881#discussion_r2484006287
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
> @@ -108,6 +128,7 @@ python3.pkgs.buildPythonApplication rec {
>  
>    # avoid homeless-shelter error in tests
>    preCheck = ''
> +    export PYTHONPATH=${python3.pkgs.protobuf}/${python3.sitePackages}:$PYTHONPATH

I moved `protobuf` from `checkInputs` to `nativeCheckInputs` and updated commit "electrum: fix building (generated protobuf files)".
