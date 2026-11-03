From: "shgew" <shgew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpdPackages.mod_auth_openidc: init at 2.4.20.4
Date: Tue, 03 Nov 2026 00:15:31 +0000
Message-ID: <538500.rc4449339326@nixpkgs.nixlore.dev>
In-Reply-To: <538500.patch.04a26da09864@nixpkgs.nixlore.dev>
References: <538500@nixpkgs.nixlore.dev> <538500.patch.04a26da09864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538500#discussion_r4449339326
X-GitHub-Login: shgew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_auth_openidc/default.nix b/pkgs/servers/http/apache-modules/mod_auth_openidc/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  configureFlags = [
> +    "--with-apxs2=${apacheHttpd.dev}/bin/apxs"
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/modules
> +    cp src/.libs/mod_auth_openidc.so $out/modules
> +  '';

The module embeds its compile flags, so the output keeps references to the `-dev` outputs of apacheHttpd, apr, aprutil, openssl, curl, jansson, zlib, glibc and pcre, plus gcc. The closure of this head is 485.8 MiB on x86_64-linux; with the references stripped, my local recipe's is 80 MiB. This is how I strip them; it needs `removeReferencesTo` in `nativeBuildInputs`, `apr`, `openssl` and `zlib` as inputs, and the `finalAttrs` form from the comment above:

```suggestion
  installPhase = ''
    runHook preInstall
    install -Dm755 src/.libs/mod_auth_openidc.so $out/modules/mod_auth_openidc.so
    runHook postInstall
  '';

  disallowedReferences =
    map lib.getDev [
      apacheHttpd
      apr
      aprutil
      curl
      openssl
      jansson
      pcre2
      zlib
      stdenv.cc.libc
    ]
    ++ [ stdenv.cc.cc ];

  postFixup = ''
    for target in ${lib.escapeShellArgs (map toString finalAttrs.disallowedReferences)}; do
      remove-references-to -t "$target" "$out/modules/mod_auth_openidc.so"
    done
  '';
```
