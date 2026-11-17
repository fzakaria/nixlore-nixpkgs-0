From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.compas: init at 2.15.1
Date: Tue, 17 Nov 2026 10:43:49 +0000
Message-ID: <519459.rc4598459663@nixpkgs.nixlore.dev>
In-Reply-To: <519459.rc4567248891@nixpkgs.nixlore.dev>
References: <519459@nixpkgs.nixlore.dev> <519459.rc4567248891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519459#discussion_r4598459663
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/compas/default.nix b/pkgs/development/python-modules/compas/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    "test_open_file_url_image"
> +    "test_open_file_url_text"
> +    "test_xml_from_url"
> +  ]
> +  ++ lib.optionals stdenv.buildPlatform.isDarwin [
> +    "test_basic_rpc_call"
> +    "test_switch_package"
> +  ];

Thanks! I had to repro the CI fails on darwin (since I don't have mac hardware) and noticed that it's on Python 3.14 and not Python 3.13. I'll look into a bit more to see if I should add `&& pythonAtLeast "3.14" && pythonAtMost "3.15"` or a better fix.
