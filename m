From: "ndonfris" <ndonfris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish-lsp: 1.0.10 -> 1.1.0
Date: Wed, 08 Oct 2025 04:28:25 +0000
Message-ID: <446470.c3379525344@nixpkgs.nixlore.dev>
In-Reply-To: <446470@nixpkgs.nixlore.dev>
References: <446470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446470#issuecomment-3379525344
X-GitHub-Login: ndonfris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, just now seeing this since I'm not a nix maintainer. 
 
The server should be working on [`v1.1.0`](https://github.com/ndonfris/fish-lsp/releases/tag/v1.1.0) and maybe the version tagged here? Unfortunately, it appears I was still getting the source maps stable on `v1.0.11` so tracking down those logs  might be tricky. 

___

To fix some of the vscode client extension's issues related to portability, I decided to bundle the whole server into a single commonjs file.

I tried to consider nix and some of the other package managers tracking the project when working on this solution. 

```sh
yarn dev # also related: `yarn build` 
```

Should build two different node dependent binaries of the server. 

- One with everything embedded (mostly for testing purposes on prereleases): `bin/fish-lsp`
- One that uses the modules installed from the `yarn install` command: `dist/fish-lsp` 
 
```
bin
├── fish-lsp.map
└── fish-lsp
dist
├── fish-lsp.d.ts
├── fish-lsp.map
└── fish-lsp 
```     

**NOTE:** symlinking to `dist/fish-lsp` is probably the ideal solution if possible. This allows error messages to use the source maps to point back to the origional `src/**/*.ts` locations causing issues.  

___
 
 > I also think the postPatch is now unnecessary - the bin/fish-lsp file seems to be removed from the repo. I don't want to remove it yet, though, until I can get the binary actually functioning.

Since the bundled build step is minifying and embedding wasm for tree-sitter into the outputted commonjs code, I removed those folders from git tracking. 

To me, the error mentioned here actually looks like it is caused by using [`out/cli.js`](https://github.com/NixOS/nixpkgs/pull/446470/files#diff-0751d1f3a4863265cab9db83269c2c8a4773cb13e47b3fafdccd86c5ec7610f1R60) instead of one of the bundled locations. The `out/` directory is now only used as an intermediate stage during the build process, to tree-shake the dependencies. 

I'm fairly confident that a similiar error came up for me when I was initially converting the test suite over to the new structure, which was resolved by mocking the embedded files with their actual content (esbuild handles this in `{dist,bin}/fish-lsp`). 

Another thing that might help is to comb through the `node_modules/` structure in [#447958](https://github.com/NixOS/nixpkgs/pull/447958). The vscode extension tagged in that PR uses  [`fish-lsp@1.1.0`](https://github.com/ndonfris/fish-lsp/releases/tag/v1.1.0) and appears to be working normally.
