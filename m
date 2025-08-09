From: "AndrewBastin" <AndrewBastin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cursor-cli: init at 0-unstable-2025-08-22
Date: Sat, 09 Aug 2025 03:06:46 +0000
Message-ID: <432035.rc2264288256@nixpkgs.nixlore.dev>
In-Reply-To: <432035.r3102474548@nixpkgs.nixlore.dev>
References: <432035@nixpkgs.nixlore.dev> <432035.r3102474548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432035#discussion_r2264288256
X-GitHub-Login: AndrewBastin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cursor-agent/package.nix b/pkgs/by-name/cu/cursor-agent/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +in
> +stdenv.mkDerivation {
> +  pname = "cursor-agent";
> +  inherit version;
> +
> +  src = sources.${hostPlatform.system};
> +
> +  nativeBuildInputs = lib.optionals hostPlatform.isLinux [ autoPatchelfHook ];

`autoPatchelfHook` fails on `aarch64-linux` with:
```
error: builder for '/nix/store/k00i012y3qq5lw13i8kdkbisa90j3l1q-cursor-agent-2025.08.08-f57cb59.drv' failed with exit code 1;
       last 25 log lines:
       >           PosixPath('/nix/store/cmzya9irvxzlkh7lfy6i82gbp0saxqj3-multiple-outputs.sh/lib'),
       >           PosixPath('/nix/store/x8c40nfigps493a07sdr2pm5s9j1cdc0-patch-shebangs.sh/lib'),
       >           PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
       >           PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
       >           PosixPath('/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh/lib'),
       >           PosixPath('/nix/store/pilsssjjdxvdphlg2h19p0bfx5q0jzkn-strip.sh/lib'),
       >           PosixPath('/nix/store/0r34311s7lka3iisjvhdaqpblqyk6g9f-gcc-wrapper-14.3.0/lib'),
       >           PosixPath('/nix/store/isdnv01pqwwwya8pwsbai2m7yyf5xhx5-binutils-wrapper-2.44/lib')],
       >  'paths': [PosixPath('/nix/store/lq5c3ap1acw9snpnkmbpmh0bkd7bm39w-cursor-agent-2025.08.08-f57cb59')],
       >  'recursive': True,
       >  'runtime_dependencies': []}
       > setting interpreter of /nix/store/lq5c3ap1acw9snpnkmbpmh0bkd7bm39w-cursor-agent-2025.08.08-f57cb59/share/cursor-agent/node
       > searching for dependencies of /nix/store/lq5c3ap1acw9snpnkmbpmh0bkd7bm39w-cursor-agent-2025.08.08-f57cb59/share/cursor-agent/node
       >     libstdc++.so.6 -> not found!
       >     libgcc_s.so.1 -> not found!
       > setting interpreter of /nix/store/lq5c3ap1acw9snpnkmbpmh0bkd7bm39w-cursor-agent-2025.08.08-f57cb59/share/cursor-agent/rg
       > searching for dependencies of /nix/store/lq5c3ap1acw9snpnkmbpmh0bkd7bm39w-cursor-agent-2025.08.08-f57cb59/share/cursor-agent/rg
       >     libgcc_s.so.1 -> not found!
       > searching for dependencies of /nix/store/lq5c3ap1acw9snpnkmbpmh0bkd7bm39w-cursor-agent-2025.08.08-f57cb59/share/cursor-agent/build/node_sqlite3.node
       > auto-patchelf: 3 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libstdc++.so.6 wanted by /nix/store/lq5c3ap1acw9snpnkmbpmh0bkd7bm39w-cursor-agent-2025.08.08-f57cb59/share/cursor-agent/node
       > error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by /nix/store/lq5c3ap1acw9snpnkmbpmh0bkd7bm39w-cursor-agent-2025.08.08-f57cb59/share/cursor-agent/node
       > error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by /nix/store/lq5c3ap1acw9snpnkmbpmh0bkd7bm39w-cursor-agent-2025.08.08-f57cb59/share/cursor-agent/rg
       > auto-patchelf failed to find all the required dependencies.
```

```suggestion
  nativeBuildInputs = lib.optionals hostPlatform.isLinux [
    autoPatchelfHook
    stdenv.cc.cc.lib
  ];
```
