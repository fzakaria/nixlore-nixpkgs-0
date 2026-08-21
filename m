From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libreqos: init at 2.2
Date: Fri, 21 Aug 2026 13:14:32 +0000
Message-ID: <549846.rc3830462014@nixpkgs.nixlore.dev>
In-Reply-To: <549846.rc3822852174@nixpkgs.nixlore.dev>
References: <549846@nixpkgs.nixlore.dev> <549846.rc3822852174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549846#discussion_r3830462014
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/libreqos.nix b/nixos/tests/libreqos.nix
> @@ -0,0 +1,106 @@
> [...]
> +            Circuit ID,Circuit Name,Device ID,Device Name,Parent Node,MAC,IPv4,IPv6,Download Min Mbps,Upload Min Mbps,Download Max Mbps,Upload Max Mbps,Comment
> +            1,Test Circuit,1,Test Device,AP_A,,100.64.0.2,,10,10,100,100,
> +          '';
> +        in
> +        [
> +          "d /var/lib/libreqos 0755 root root -"
> +          "L+ /var/lib/libreqos/network.json - - - - ${network}"
> +          "L+ /var/lib/libreqos/ShapedDevices.csv - - - - ${dev}"

no upstream python code hard code the paths and they are usually mutable runtime data where web UI rewrites them in place

declaratively configure these paths are rare (but used in test)
