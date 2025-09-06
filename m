From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {intel-compute-runtime{,-legacy1},intel-graphics-compiler}: drop; opencl-clang: 15.0.1 -> 21.1.0
Date: Sat, 06 Sep 2025 02:07:13 +0000
Message-ID: <440272.rc2326369826@nixpkgs.nixlore.dev>
In-Reply-To: <440272.rc2323779498@nixpkgs.nixlore.dev>
References: <440272@nixpkgs.nixlore.dev> <440272.rc2323779498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440272#discussion_r2326369826
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1185,6 +1185,9 @@ mapAliases {
>    inotifyTools = inotify-tools;
>    insync-emblem-icons = throw "'insync-emblem-icons' has been removed, use 'insync-nautilus' instead"; # Added 2025-05-14
>    inter-ui = throw "'inter-ui' has been renamed to/replaced by 'inter'"; # Converted to throw 2024-10-17
> +  intel-compute-runtime = throw "intel-graphics-compiler has been removed, as it does not build with supported LLVM versions; consider using Mesa’s Rusticl implementation of OpenCL"; # Added 2025-08-22

I concur. To my understanding,  `intel-compute-runtime` provides not only OpenCL but is also the implementation for `level-zero` on Intel GPUs and thereby required to run e.g. SYCL programs.
It could fall back to OpenCL under the hood, but that loses out on performance and features (like hardware intrinsics).
