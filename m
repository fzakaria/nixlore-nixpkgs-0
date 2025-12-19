From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: roslyn-ls: include razor extensions
Date: Fri, 19 Dec 2025 12:04:03 +0000
Message-ID: <472357.c3674822619@nixpkgs.nixlore.dev>
In-Reply-To: <472357@nixpkgs.nixlore.dev>
References: <472357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472357#issuecomment-3674822619
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zspher from what I see in roslyn.nvim: 
```lua
    if razor_extension_path ~= nil then
        cmd = vim.list_extend(cmd, {
            "--razorSourceGenerator="
                .. vim.fs.joinpath(razor_extension_path, "Microsoft.CodeAnalysis.Razor.Compiler.dll"),
            "--razorDesignTimePath="
                .. vim.fs.joinpath(razor_extension_path, "Targets", "Microsoft.NET.Sdk.Razor.DesignTime.targets"),
            "--extension",
            vim.fs.joinpath(razor_extension_path, "Microsoft.VisualStudioCode.RazorExtension.dll"),
        })
    end
    return cmd
```
means:
- This plugin currently only handles roslyn installed through mason (razor_extension_path relies on `$MASON`), so whatever we do in nixpkgs it won't "just work" with the current state of the plugin
- in that case user would need to manually add
  ```lua
          cmd = vim.list_extend(cmd, {
              "--razorSourceGenerator="
                  .. vim.fs.joinpath(razor_extension_path, "Microsoft.CodeAnalysis.Razor.Compiler.dll"),
              "--razorDesignTimePath="
                  .. vim.fs.joinpath(razor_extension_path, "Targets", "Microsoft.NET.Sdk.Razor.DesignTime.targets"),
              "--extension",
              vim.fs.joinpath(razor_extension_path, "Microsoft.VisualStudioCode.RazorExtension.dll"),
          })
  ```
  in their config
- This means, that the result we'd like to have in nixpkgs is to have a way to easily discover the location of those 3 files.
- A potential solution would be to include them in `${pkgs.roslyn-ls}/lib/razor` folder. Then on runtime, users could point there like so:
  ```lua
  -- rough pseudocode
  local razor_extension_path = vim.system("which Microsoft.CodeAnalysis.LanguageServer") .. "../lib/razor"
  ```
- later, roslyn.nvim could be extended to auto-detect this not only for mason installations, but also for nixpkgs

Does this make sense?
