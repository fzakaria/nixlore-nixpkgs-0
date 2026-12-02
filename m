From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] archivebox: init module and package (re-init?)
Date: Wed, 02 Dec 2026 19:26:51 +0000
Message-ID: <523852.rc4774781751@nixpkgs.nixlore.dev>
In-Reply-To: <523852.rc4599034660@nixpkgs.nixlore.dev>
References: <523852@nixpkgs.nixlore.dev> <523852.rc4599034660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523852#discussion_r4774781751
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests-futures/default.nix b/pkgs/development/python-modules/requests-futures/default.nix
> @@ -35,6 +35,8 @@ buildPythonPackage rec {
>      werkzeug
>    ];
>  
> +  __darwinAllowLocalNetworking = true;

You were right that it isn't needed for Hydra. The tests only fail under a sandboxed local darwin build (pytest-httpbin can't bind its local server), and since it's unrelated to archivebox and causes a pile of rebuilds, I've dropped the commit from this PR.
