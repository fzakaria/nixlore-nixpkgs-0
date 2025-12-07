From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udev-hid-bpf: init at 2.2.0-20251121
Date: Sun, 07 Dec 2025 09:16:28 +0000
Message-ID: <466876.rc2596180928@nixpkgs.nixlore.dev>
In-Reply-To: <466876.patch.2ac7ffe8667e@nixpkgs.nixlore.dev>
References: <466876@nixpkgs.nixlore.dev> <466876.patch.2ac7ffe8667e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466876#discussion_r2596180928
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/udev-hid-bpf/package.nix b/pkgs/by-name/ud/udev-hid-bpf/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +  patchPhase = ''
> +    sed -i '1s|.*|#!${python3}/bin/python3|' tools/generate-hwdb.py
> +    sed -i '266s|libbpf\.so|${libbpf}/lib/libbpf.so|' test/btf.py
> +  '';
> +
> +  configurePhase = ''
> +    meson setup -Dprefix=$out -Dudevdir=$out/etc build

You can set something like `mesonFlags = [ "-Dudevdir=${placeholder "out"}/etc" ]`. No need for overriding `configurePhase`.

Also, should probably set `-Dbpfs=testing,stable`
