From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.clang-tools: add support for -cxx-isystem
Date: Sun, 21 Dec 2025 09:00:15 +0000
Message-ID: <462747.c3678611884@nixpkgs.nixlore.dev>
In-Reply-To: <462747@nixpkgs.nixlore.dev>
References: <462747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462747#issuecomment-3678611884
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for my personal projects, I created an overlay, putting that in a file in `~/.config/nixpkgs/overlays/clang-tools-patch.nix`

with content
```nix
# Locally applying PR 462747, which modifies the wrapper, that ends up named
# clangd in the final package. So patch that `clangd` script with that change.
# The patch contains a path to the wrapper, but we apply it directly to the
# clangd script where it ends up in.
##

# Define a transformation, then apply it to all llvm versions of interest.
final: prev:
let
  # Transformations for each version
  patchClangTools = llvmPkgSet: llvmPkgSet.overrideScope (lfinal: lprev: {
    clang-tools = lprev.clang-tools.overrideAttrs (oldAttrs: {
      postInstall = (oldAttrs.postInstall or "") + ''
        echo "Applying PR 462747 patch to the generated clangd wrapper..."
        patch -i ${prev.fetchpatch {
          url = "https://github.com/NixOS/nixpkgs/pull/462747.diff";
          hash = "sha256-WDP/WJAflkYw8YQDgXK3q9G7/Z6BXTu7QpNGAKjO3co=";
        }} $out/bin/clangd
      '';
    });
  });

  # ... all the llvm version we'd like to apply this to
  llvm_versions = [ "17" "18" "19" "20" "21" ];

in
prev.lib.genAttrs (map (v: "llvmPackages_${v}") llvm_versions) (name: 
  patchClangTools prev.${name}
)
```

`nix-shell` will look in that directory and apply overlays found.

So using clang-tools now  `nix-shell -p llvmPackages_21.clang-tools` will use the patched version.
