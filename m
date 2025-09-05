From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {intel-compute-runtime{,-legacy1},intel-graphics-compiler}: drop; opencl-clang: 15.0.1 -> 21.1.0
Date: Fri, 05 Sep 2025 00:08:36 +0000
Message-ID: <440272.rc2323779498@nixpkgs.nixlore.dev>
In-Reply-To: <440272.patch.9dbc1ae3715e@nixpkgs.nixlore.dev>
References: <440272@nixpkgs.nixlore.dev> <440272.patch.9dbc1ae3715e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440272#discussion_r2323779498
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1185,6 +1185,9 @@ mapAliases {
>    inotifyTools = inotify-tools;
>    insync-emblem-icons = throw "'insync-emblem-icons' has been removed, use 'insync-nautilus' instead"; # Added 2025-05-14
>    inter-ui = throw "'inter-ui' has been renamed to/replaced by 'inter'"; # Converted to throw 2024-10-17
> +  intel-compute-runtime = throw "intel-graphics-compiler has been removed, as it does not build with supported LLVM versions; consider using Mesa’s Rusticl implementation of OpenCL"; # Added 2025-08-22

I've spent way to much time already trying to support the GPU and CPU hardware acceleration features of my devices and from that I learned that things which should be compatible in theory are not always compatible in practice and there exist some programs which only work with one variant of hardware acceleration and not another one. I have a really hard time believing that this switch generally just works for all programs and think this is not a great migration path for all things.
