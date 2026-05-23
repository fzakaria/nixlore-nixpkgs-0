From: "u3kkasha" <u3kkasha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antigravity-cli: init at 1.0.2
Date: Sat, 23 May 2026 10:10:10 +0000
Message-ID: <523246.rc3292568813@nixpkgs.nixlore.dev>
In-Reply-To: <523246.rc3292527184@nixpkgs.nixlore.dev>
References: <523246@nixpkgs.nixlore.dev> <523246.rc3292527184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523246#discussion_r3292568813
X-GitHub-Login: u3kkasha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-cli/package.nix b/pkgs/by-name/an/antigravity-cli/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    inherit (source) url hash;
> +  };
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  nativeBuildInputs = [ makeWrapper ] ++ lib.optionals stdenv.isLinux [ autoPatchelfHook ];
> +  buildInputs = lib.optionals stdenv.isLinux [ libsecret ];

You're absolutely right. I verified with `ldd` and `strings` that `libsecret` is not linked or referenced by the binary. I've removed it along with the unused `makeWrapper` to keep the derivation minimal and clean.
