From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udev-hid-bpf: init at 2.2.0-20251121
Date: Sun, 07 Dec 2025 06:58:57 +0000
Message-ID: <466876.rc2596113937@nixpkgs.nixlore.dev>
In-Reply-To: <466876.patch.2ac7ffe8667e@nixpkgs.nixlore.dev>
References: <466876@nixpkgs.nixlore.dev> <466876.patch.2ac7ffe8667e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466876#discussion_r2596113937
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/udev-hid-bpf/package.nix b/pkgs/by-name/ud/udev-hid-bpf/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  # mesonFlags = [
> +  #   "-Dprefix=$out"
> +  #   "-Dudev-dir=$out/etc"
> +  # ];
> +
> +  patchPhase = ''
> +    sed -i '1s|.*|#!${python3}/bin/python3|' tools/generate-hwdb.py
> +    sed -i '266s|libbpf\.so|${libbpf}/lib/libbpf.so|' test/btf.py

Something like:

```
    patchShebangs tools/generate-hwdb.py
    substituteInPlace test/btf.py \
      --replace-fail "'/usr/include/@0@'.format(target_triplet)" "'${lib.getInclude linuxHeaders}/include'"
```

Using `sed` directly is fragile and doesn't catch problems when the files are updated
