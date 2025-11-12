From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yt-dlp: 2025.10.22 -> 2025.11.12, add JS runtime
Date: Wed, 12 Nov 2025 16:39:31 +0000
Message-ID: <460892.c3522853427@nixpkgs.nixlore.dev>
In-Reply-To: <460892@nixpkgs.nixlore.dev>
References: <460892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460892#issuecomment-3522853427
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@VlaDexa You can use the PR code in your own config (if you have questions, ask on discourse.nixos.org, I won't discuss that here). But the main objection to adding a huge lockfile is that such lockfiles tend to bloat the nixpkgs tarballs and affect everyone, and puts an extra maintenance burden for every single update.

@SuperSandro2000 I am also still getting the same error.

```
nix build github:mynacol/nixpkgs/1894706397946f80a48ae976b2bb85f54546d618#yt-dlp                                                  
error: builder for '/nix/store/qb5kpj1pvasqgvy6wr3n7di7ghx991bl-npm-deps.drv' failed with exit code 1;
       last 16 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/qakqvxzry0194vmyqzidibvjnfzrcmya-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       >
       > ERROR: The package-lock.json file does not exist!
       >
       > package-lock.json is required to make sure that npmDepsHash doesn't change
       > when packages are updated on npm.
       >
       > Hint: You can copy a vendored package-lock.json file via postPatch.
       >
       For full logs, run 'nix log /nix/store/qb5kpj1pvasqgvy6wr3n7di7ghx991bl-npm-deps.drv'.
error: 1 dependencies of derivation '/nix/store/2y5yx8spaqkrppplhgislqgg9ywb861b-yt-dlp-ejs-0.3.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/riram0xcxr1vsa9h90b9prhqklswwjdi-yt-dlp-2025.11.12.drv' failed to build
```
