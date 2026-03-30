From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jai-jail: init at 0.3
Date: Mon, 30 Mar 2026 08:14:25 +0000
Message-ID: <504873.rc3008242007@nixpkgs.nixlore.dev>
In-Reply-To: <504873.rc3008216306@nixpkgs.nixlore.dev>
References: <504873@nixpkgs.nixlore.dev> <504873.rc3008216306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504873#discussion_r3008242007
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jai-jail/package.nix b/pkgs/by-name/ja/jai-jail/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  # Create the sysusers config in the output
> +  postInstall = ''
> +    mkdir -p $out/lib/sysusers.d
> +    cat > $out/lib/sysusers.d/jai.conf <<EOF
> +    u! ${finalAttrs.jaiUser} - "JAI sandbox untrusted user"
> +    EOF
> +  '';

If I understand this correctly, the upstream Automake is already handled this as:

```Makefile
sysusersdir = $(prefix)/lib/sysusers.d
sysusers_DATA = jai.conf
```
While `jai.conf` is being generated in `configure.ac` with our `configureFlags`:

```Makefile
AC_CONFIG_FILES([Makefile tests/Makefile jai.conf tests/common.sh tests/setup-setuid.sh])
```

Correct me if I am wrong.
