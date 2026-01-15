From: "zspher" <zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: roslyn-ls: include razor extensions
Date: Thu, 15 Jan 2026 03:25:14 +0000
Message-ID: <472357.c3752734454@nixpkgs.nixlore.dev>
In-Reply-To: <472357@nixpkgs.nixlore.dev>
References: <472357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472357#issuecomment-3752734454
X-GitHub-Login: zspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi just saw this.
to get `vscode-extensions.ms-dotnettools.csharp` working with neovim:
1. expose binaries to PATH using the ff package file and then install
```nix
{
  stdenvNoCC,
  ms-dotnettools, # custom updated to v2.110.4
}:
stdenvNoCC.mkDerivation {
  pname = "csharp-tools";
  version = "0.1";

  src = ./.;

  buildInputs = [
    ms-dotnettools
  ];

  installPhase =
    let
      root = "${ms-dotnettools}/share/vscode/extensions/ms-dotnettools.csharp";
    in
    ''
      runHook preInstall

      mkdir -p $out/bin
      mkdir -p $out/lib

      ln -s ${root}/.roslyn/Microsoft.CodeAnalysis.LanguageServer $out/bin/roslyn-ls

      runHook postInstall
    '';
}

```
2. use the ff. neovim config
```lua
  {
    "seblyng/roslyn.nvim",
    ft = { "cs", "razor" },
    ---@module 'roslyn.config'
    ---@type RoslynNvimConfig
    opts = {
      silent = true,
      filewatching = "off",
    },
    init = function()
      vim.filetype.add {
        extension = {
          razor = "razor",
          cshtml = "razor",
        },
      }
      local razor = vim.fs.joinpath(
        vim.fn.fnamemodify(vim.fn.resolve(vim.fn.exepath "roslyn-ls"), ":h:h"),
        ".razorExtension"
      )
      local cmd = {
        "roslyn-ls",
        "--stdio",
        "--logLevel=Information",
        "--extensionLogDirectory=" .. vim.fs.dirname(vim.lsp.get_log_path()),
        "--razorSourceGenerator="
          .. vim.fs.joinpath(razor, "Microsoft.CodeAnalysis.Razor.Compiler.dll"),
        "--razorDesignTimePath=" .. vim.fs.joinpath(
          razor,
          "Targets",
          "Microsoft.NET.Sdk.Razor.DesignTime.targets"
        ),
        "--extension",
        vim.fs.joinpath(razor, "Microsoft.VisualStudioCode.RazorExtension.dll"),
      }
      vim.lsp.config("roslyn", {
        cmd = cmd,
      })
    end,
  },

```
