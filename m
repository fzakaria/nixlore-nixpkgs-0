From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vllm-tt-plugin: init at 0.1.0-unstable-2026-10-09
Date: Mon, 12 Oct 2026 16:23:51 +0000
Message-ID: <569767.rc4250201311@nixpkgs.nixlore.dev>
In-Reply-To: <569767.rc4239107835@nixpkgs.nixlore.dev>
References: <569767@nixpkgs.nixlore.dev> <569767.rc4239107835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569767#discussion_r4250201311
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ttnn/default.nix b/pkgs/development/python-modules/ttnn/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +  ];
> +
> +  postInstall = ''
> +    mkdir -p $out/${python.sitePackages}/ttnn/runtime
> +    ln -s ${tt-metal'.sfpi} $out/${python.sitePackages}/ttnn/runtime/sfpi
> +  '';
> +
> +  pythonImportsCheck = [ "ttnn" ];

I know, `doCheck = false;` is the default behavior, but we decide to explicitly set it to make it obvious and explain why.
