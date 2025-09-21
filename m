From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.makeAlias: init with by-name support
Date: Sun, 21 Sep 2025 15:24:34 +0000
Message-ID: <442066.rc2366276118@nixpkgs.nixlore.dev>
In-Reply-To: <442066.patch.9a9f61eca5ea@nixpkgs.nixlore.dev>
References: <442066@nixpkgs.nixlore.dev> <442066.patch.9a9f61eca5ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442066#discussion_r2366276118
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -290,31 +290,116 @@ in
> [...]
> +            linux_ham = {
> +              type = "alias";
> +              release = "25.11";
> +              reason = "in favour of the standard kernel packages";
> +            };
> +          };
> +        in
> +        (lib.mapAttrs (lib.makeAlias kernels) aliases) // { _isAlias = name: aliases ? ${name}; }

Yuck. This is too much ceremony – I think we have to find something better here. Whether that’s just defining these under an `__aliases` sub‐attribute‐set, or having these in line as `mkAlias` calls adjacent to the regular packages, or whatever. (I haven’t reviewed the implementation strategy enough to predict the issues these will cause, but I think this is no good, and I believe we can do better by making our scope creation functions etc. smarter.)
