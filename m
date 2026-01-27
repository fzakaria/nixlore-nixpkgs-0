From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-bin: init at 2.1.20
Date: Tue, 27 Jan 2026 07:06:12 +0000
Message-ID: <482651.rc2730556555@nixpkgs.nixlore.dev>
In-Reply-To: <482651.patch.710be23bf524@nixpkgs.nixlore.dev>
References: <482651@nixpkgs.nixlore.dev> <482651.patch.710be23bf524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482651#discussion_r2730556555
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code-bin/package.nix b/pkgs/by-name/cl/claude-code-bin/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +      # Only patch interpreter (not RPATH) to avoid corrupting Bun's embedded bytecode.
> +      lib.optionalString stdenv.hostPlatform.isLinux ''
> +        patchelf --set-interpreter ${glibc}/lib/ld-linux-${
> +          if stdenv.hostPlatform.isx86_64 then "x86-64.so.2" else "aarch64.so.1"
> +        } $out/bin/claude
> +      ''
> +    }
> +

I think we can just use autoPatchelfHook instead.

```suggestion

```
