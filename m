From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchgit: take `postCheckout` to allow gathering revision and commit metadata without leaving `.git`
Date: Tue, 16 Dec 2025 16:29:01 +0000
Message-ID: <465497.rc2623959905@nixpkgs.nixlore.dev>
In-Reply-To: <465497.rc2623450479@nixpkgs.nixlore.dev>
References: <465497@nixpkgs.nixlore.dev> <465497.rc2623450479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465497#discussion_r2623959905
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/tests.nix b/pkgs/build-support/fetchgit/tests.nix
> @@ -17,6 +17,33 @@
> [...]
> +    name = "describe-tag-nix-source";
> +    url = "https://github.com/NixOS/nix";
> +    tag = "2.3.15";
> +    hash = "sha256-7DszvbCNTjpzGRmpIVAWXk20P0/XTrWZ79KSOGLrUWY=";
> +    postCheckout = ''
> +      { git -C "$out" describe || echo "git describe failed"; } | tee describe-output.txt
> +    '';
> +  };

> * Include `describe-output.txt` in the output directory, so a change in the output will cause a build failure when the hash doesn't match.
>       ```
>       { git -C "$out" describe || echo "git describe failed"; } | tee "$out"/describe-output.txt
>       ```

That's what I intended to do. I forgot the `"$out"/describe-output.txt`.
