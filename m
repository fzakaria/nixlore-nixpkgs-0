From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 22:54:45 +0000
Message-ID: <525997.rc3376810433@nixpkgs.nixlore.dev>
In-Reply-To: <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3376810433
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prototext-codec/default.nix b/pkgs/development/python-modules/prototext-codec/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +    Version: ${version}
> +  '';
> +  distInfoWheel = writeText "prototext-codec-WHEEL" ''
> +    Wheel-Version: 1.0
> +    Generator: nixpkgs
> +    Root-Is-Purelib: false
> +    Tag: py3-none-any
> +  '';

The generated `WHEEL` metadata declares `Tag: py3-none-any`, but this package installs a compiled extension (`.so`) and is not `none-any`. Even if you're only providing minimal dist-info, incorrect wheel tags can confuse tooling that reads dist metadata. Consider either omitting the `WHEEL` file entirely (if not needed) or emitting a more accurate platform/python tag.
