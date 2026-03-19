From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.{tenable,faraday-agent-parameters-types},faraday-agent-dispatcher: fix build
Date: Thu, 19 Mar 2026 22:48:44 +0000
Message-ID: <499385.rc2963116504@nixpkgs.nixlore.dev>
In-Reply-To: <499385.patch.daaf7c78f530@nixpkgs.nixlore.dev>
References: <499385@nixpkgs.nixlore.dev> <499385.patch.daaf7c78f530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499385#discussion_r2963116504
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytenable/default.nix b/pkgs/development/python-modules/pytenable/default.nix
> @@ -24,16 +24,29 @@
> [...]
> +      repo = "marshmallow";
> +      tag = "3.26.2";
> +      hash = "sha256-ioe+aZHOW8r3wF3UknbTjAP0dEggd/NL9PTkPVQ46zM=";
> +    };
> +    disabledTests = super.disabledTests ++ [
> +      "test_from_timestamp_with_overflow_value"
> +    ];
> +  });

You can pin it but introduce a new package rather than using overridePythonAttrs: https://github.com/NixOS/nixpkgs/pull/421201
