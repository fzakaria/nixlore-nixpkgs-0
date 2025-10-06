From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librespeed: init
Date: Mon, 06 Oct 2025 00:03:40 +0000
Message-ID: <448889.rc2404736258@nixpkgs.nixlore.dev>
In-Reply-To: <448889.patch.b17ca19e8fc1@nixpkgs.nixlore.dev>
References: <448889@nixpkgs.nixlore.dev> <448889.patch.b17ca19e8fc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448889#discussion_r2404736258
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librespeed.nix b/nixos/modules/services/web-apps/librespeed.nix
> @@ -0,0 +1,454 @@
> [...]
> +              (lib.mapAttrs (
> +                name: file: ''
> +                  cat >>''${RUNTIME_DIRECTORY%%:*}/config.toml <<EOF
> +                  ${name}="$(<${lib.escapeShellArg file})"
> +                  EOF
> +                ''
> +              ))
> +              (lib.concatLines lib.attrValues)

`lib.concatLines` expects a list as its argument, but `lib.attrValues` returns a list. The correct usage should be `(lib.concatStringsSep \"\\n\" (lib.attrValues))` or use `lib.pipe` with `lib.concatLines` directly on the list.
```suggestion
              lib.attrValues
              lib.concatLines
```
