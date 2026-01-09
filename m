From: "gmvar" <gmvar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rust-script: add acuteaangle to maintainers, add missing dependency, refactor
Date: Fri, 09 Jan 2026 19:04:25 +0000
Message-ID: <469442.c3730217481@nixpkgs.nixlore.dev>
In-Reply-To: <469442@nixpkgs.nixlore.dev>
References: <469442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469442#issuecomment-3730217481
X-GitHub-Login: gmvar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the issue, nix-shell (even with --pure) automatically sources the stdenv and that includes a c compiler. 
For example (using the same input as above):
```bash
$ nix-shell --pure -I 'nixpkgs=https://github.com/NixOS/nixpkgs/archive/0b0a7f4b6bb97788c8e4d8ec42973b5bd73d4afb.tar.gz' -p which

[nix-shell:~]$ which cc
/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/cc
```

That is why running your nix-shell command is successful. 
Outside of the nix-shell, I assume you had a global c compiler or at least a dev-shell defined while developing this? That may be why you didn't run into this issue.

The following diff fixed this for me.
```diff
   postInstall = ''
     wrapProgramBinary $out/bin/rust-script \
-      --prefix PATH : ${lib.makeBinPath [ pkgs.cargo ]}
+      --prefix PATH : ${
+        lib.makeBinPath [
+          pkgs.cargo
+          pkgs.rustc
+          pkgs.stdenv.cc
+        ]
+      }
   '';
 
   passthru.updateScript = nix-update-script { };
```
