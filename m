From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] leanPackages.lean4: 4.29.0 -> 4.30.0
Date: Fri, 24 Apr 2026 12:31:58 +0000
Message-ID: <511524.rc3137688540@nixpkgs.nixlore.dev>
In-Reply-To: <511524.patch.b606786817d8@nixpkgs.nixlore.dev>
References: <511524@nixpkgs.nixlore.dev> <511524.patch.b606786817d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511524#discussion_r3137688540
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lean-modules/lean4/default.nix b/pkgs/development/lean-modules/lean4/default.nix
> @@ -112,22 +112,19 @@ in
> [...]
> -        | perl -pe "s|\Q${oldStorePath}\E|$newStorePath|g" \
> -        > "$bin.tmp"
> -      chmod +x "$bin.tmp"
> -      mv "$bin.tmp" "$bin"
> +    for bin in ${lean4}/bin/*; do
> +      test -f "$bin" || continue
> +      rm -f "$out/bin/$(basename "$bin")"
> +      cp "$bin" "$out/bin/"

Perhaps it might be shorter to use `install` here ?
