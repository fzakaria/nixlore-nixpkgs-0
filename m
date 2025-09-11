From: "DESPsyched" <DESPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kafka-python: re-init at 2.3.2
Date: Thu, 11 Sep 2025 05:00:26 +0000
Message-ID: <441688.rc2338571693@nixpkgs.nixlore.dev>
In-Reply-To: <441688.rc2337360155@nixpkgs.nixlore.dev>
References: <441688@nixpkgs.nixlore.dev> <441688.rc2337360155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441688#discussion_r2338571693
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kafka-python/default.nix b/pkgs/development/python-modules/kafka-python/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  nativeCheckInputs = [
> +    pytest-mock
> +    pytest-timeout
> +    pytestCheckHook
> +  ];
> +  checkInputs = [
> +    crc32c
> +  ];

Those deps should remain in `checkInputs` and not be merged into `nativeCheckInputs`, right?

It's my understanding that `nativeCheckInputs` is for the tooling that builds the test environment and `checkInputs` is for the deps being used during the testing process.
