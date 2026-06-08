From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 22:54:45 +0000
Message-ID: <525997.rc3376810445@nixpkgs.nixlore.dev>
In-Reply-To: <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3376810445
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fdp-scan/default.nix b/pkgs/development/python-modules/fdp-scan/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +    Version: ${version}
> +  '';
> +  distInfoWheel = writeText "fdp-scan-WHEEL" ''
> +    Wheel-Version: 1.0
> +    Generator: nixpkgs
> +    Root-Is-Purelib: false
> +    Tag: py3-none-any
> +  '';

Same issue as `prototext-codec`: `Tag: py3-none-any` is incorrect for a compiled extension. It would be better to omit `WHEEL` (if the goal is only `importlib.metadata`) or provide accurate tags to avoid misleading metadata.
