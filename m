From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Wed, 09 Sep 2026 11:15:44 +0000
Message-ID: <557896.rc3967730237@nixpkgs.nixlore.dev>
In-Reply-To: <557896.rc3963700344@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.rc3963700344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r3967730237
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpm/package.nix b/pkgs/development/compilers/swift/by-name/sw/swiftpm/package.nix
> @@ -0,0 +1,169 @@
> [...]
> +    cmake
> +    ninja
> +    swift
> +  ];
> +
> +  propagatedBuildInputs = [ swiftpmHook ];
> +
> +  buildInputs = [

In the spirit of this, I dropped oxipng and libtiff as dependencies of Swift Build. If a package needs to do PNG or TIFF stuff, they can include them as dependencies. This reduces the SwiftPM closure size a bit and reduces the amount of stuff needed to build SwiftPM (even if it appears Rust is still a transitive dependency somewhere).
