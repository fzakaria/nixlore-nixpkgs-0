From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] surfshark: init
Date: Thu, 12 Mar 2026 00:34:21 +0000
Message-ID: <498676.rc2921653871@nixpkgs.nixlore.dev>
In-Reply-To: <498676.patch.a54244d311db@nixpkgs.nixlore.dev>
References: <498676@nixpkgs.nixlore.dev> <498676.patch.a54244d311db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498676#discussion_r2921653871
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surfshark/package.nix b/pkgs/by-name/su/surfshark/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +      $out/share/surfshark/libvulkan.so.1
> +
> +    # Patch bundled GL libs rpath
> +    patchelf $out/share/surfshark/lib*GL* --set-rpath ${libPath} || true
> +
> +    makeBinaryWrapper $out/share/surfshark/surfshark $out/bin/surfshark \
> +      --add-flags "--no-sandbox" \
> +      --prefix PATH : ${binPath} \

```suggestion
      --prefix PATH : ${lib.makeBinPath [
        coreutils
        procps
        which
        iputils
      ]} \
```
