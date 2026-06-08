From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 22:54:45 +0000
Message-ID: <525997.rc3376810462@nixpkgs.nixlore.dev>
In-Reply-To: <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3376810462
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prototext-codec/default.nix b/pkgs/development/python-modules/prototext-codec/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +
> +let
> +  version = "0.2.0";
> +  distInfoMeta = writeText "prototext-codec-METADATA" ''
> +    Metadata-Version: 2.4
> +    Name: prototext-codec
> +    Version: ${version}
> +  '';

Both `prototext-codec` and `fdp-scan` duplicate the same 'manual dist-info' machinery (METADATA/WHEEL writeText + install logic). This makes updates error-prone (e.g., keeping tags/fields consistent). Consider factoring this into a small shared helper (e.g., a local `let` function) or switching to a standard Python/Rust packaging hook (where feasible) so metadata generation is handled uniformly.
