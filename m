From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cantus: init at 0.4.0
Date: Mon, 22 Dec 2025 05:07:34 +0000
Message-ID: <472964.c3680492030@nixpkgs.nixlore.dev>
In-Reply-To: <472964@nixpkgs.nixlore.dev>
References: <472964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472964#issuecomment-3680492030
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built your thing without wrapping, one of the libraries (Wayland) does get linked:
```console
$ ldd result/bin/cantus
	linux-vdso.so.1 (0x00007fb3eef6c000)
	libwayland-client.so.0 => /nix/store/h9grlk1b07l80k6rnmyliawg25bdpsv5-wayland-1.24.0/lib/libwayland-client.so.0 (0x00007fb3eef53000)
	libm.so.6 => /nix/store/xx7cm72qy2c0643cm1ipngd87aqwkcdp-glibc-2.40-66/lib/libm.so.6 (0x00007fb3ee318000)
	libgcc_s.so.1 => /nix/store/xm08aqdd7pxcdhm0ak6aqb1v7hw5q6ri-gcc-14.3.0-lib/lib/libgcc_s.so.1 (0x00007fb3eef25000)
	libc.so.6 => /nix/store/xx7cm72qy2c0643cm1ipngd87aqwkcdp-glibc-2.40-66/lib/libc.so.6 (0x00007fb3ee000000)
	libffi.so.8 => /nix/store/b9p0zpa93hwvh4d0r1rmgc2500yx2ldn-libffi-3.5.2/lib/libffi.so.8 (0x00007fb3eef12000)
	/nix/store/xx7cm72qy2c0643cm1ipngd87aqwkcdp-glibc-2.40-66/lib/ld-linux-x86-64.so.2 => /nix/store/xx7cm72qy2c0643cm1ipngd87aqwkcdp-glibc-2.40-66/lib64/ld-linux-x86-64.so.2 (0x00007fb3eef6e000)
```

so let's do this instead:
```diff
   buildInputs = [
-    libxkbcommon
     wayland
-    vulkan-loader
   ];

   postInstall = ''
     wrapProgram $out/bin/cantus \
-      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath buildInputs}
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          libxkbcommon
+          vulkan-loader
+        ]
+      }
   '';
```

on a less related note: why did you branch out from an October commit?
