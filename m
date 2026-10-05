From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosh: init at 0.4.0
Date: Mon, 05 Oct 2026 18:36:02 +0000
Message-ID: <568314.rc4187447697@nixpkgs.nixlore.dev>
In-Reply-To: <568314.patch.5b6f34782042@nixpkgs.nixlore.dev>
References: <568314@nixpkgs.nixlore.dev> <568314.patch.5b6f34782042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568314#discussion_r4187447697
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosh/package.nix b/pkgs/by-name/co/cosh/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    cosh_bin=$(find target -name cosh -type f -executable | head -n 1)
> +    mkdir -p "target/release"
> +    ln -sf "$PWD/$cosh_bin" target/release/cosh
> +    make all prefix="$out"
> +  '';
> +
> +  # Tests require:
> +  # • /etc/resolv.conf (VM::new panics without)

(feel free to ignore) This seems like a strange brittleness and potentially worth reporting upstream.
