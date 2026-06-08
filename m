From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 13:54:25 +0000
Message-ID: <525997.rc3373733764@nixpkgs.nixlore.dev>
In-Reply-To: <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3373733764
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prototext-codec/default.nix b/pkgs/development/python-modules/prototext-codec/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    cargo
> +    rustc
> +    rustPlatform.cargoSetupHook
> +    pkgs.protobuf # for protoc — pkgs.protobuf is the C++ tool; plain `protobuf` resolves to the Python library in this scope
> +  ];

Avoid taking a full `pkgs` argument just to access `pkgs.protobuf`; it makes the derivation less composable and can complicate overrides/cross evaluation. Prefer passing the `protoc`-providing package as an explicit argument (e.g., `protobuf`/`protobuf3` for the C++ package) and renaming the Python dependency to something unambiguous (e.g., `pythonProtobuf`) so you can reference both without reaching into `pkgs`.
