From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.vscode-diff-nvim: init at 2025-11-26
Date: Wed, 26 Nov 2025 10:29:55 +0000
Message-ID: <465208.c3580662480@nixpkgs.nixlore.dev>
In-Reply-To: <465208@nixpkgs.nixlore.dev>
References: <465208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465208#issuecomment-3580662480
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to build the library for this one:
```
Attempting to require module: vscode-diff.version
Installing libvscode-diff v1.1.0 for linux x64...
Downloading from: https://github.com/esmuellert/vscode-diff.nvim/releases/download/v1.1.0/libvscode_diff_linux_x64_1.1.0.so
Error detected while processing /nix/store/az32yjynlzmgs0x94fzbvsfj37gvmi4g-vimplugin-vscode-diff.nvim-2025-11-26/plugin/vscode-diff.lua:
Failed to download library: No download tool found. Please install curl or wget.E5113: Error while calling lua chunk: ...gin-vscode-diff.nvim-2025-11-26/lua/vscode-diff/diff.lua:32: libvscode-diff not found and automatic installation failed: Failed to download library: No download tool found. Please install curl or wget.
Troubleshooting:
1. Check that curl or wget is installed
2. Verify internet connectivity to github.com
3. Try manual install: :CodeDiff install!
4. Or build from source: run 'make' (Unix) or 'build.cmd' (Windows)
5. Download manually from: https://github.com/esmuellert/vscode-diff.nvim/releases
stack traceback:
        [C]: in function 'error'
        ...gin-vscode-diff.nvim-2025-11-26/lua/vscode-diff/diff.lua:32: in main chunk
        [C]: in function 'require'
        ...de-diff.nvim-2025-11-26/lua/vscode-diff/auto_refresh.lua:5: in main chunk
        [C]: in function 'require'
        ...ode-diff.nvim-2025-11-26/lua/vscode-diff/render/view.lua:8: in main chunk
        [C]: in function 'require'
        ...ode-diff.nvim-2025-11-26/lua/vscode-diff/render/init.lua:5: in main chunk
        [C]: in function 'require'
        ...lugin-vscode-diff.nvim-2025-11-26/plugin/vscode-diff.lua:7: in main chunk
Entering Ex mode.  Type "visual" to go to Normal mode.
:Failed to require module: vscode-diff.version
```
Have a look at other examples in `overrides.nix` and `non-generated/`.
