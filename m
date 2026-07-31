From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vscode-extensions.ms-python.vscode-python-envs.src
Date: Fri, 31 Jul 2026 22:16:29 +0000
Message-ID: <533228.c5147927049@nixpkgs.nixlore.dev>
In-Reply-To: <533228@nixpkgs.nixlore.dev>
References: <533228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533228#issuecomment-5147927049
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I'm the maintainer of this package, thanks for reporting. I can actually reproduce this issue by running: `nix-build -A vscode-extensions.ms-python.vscode-python-envs.src --check --keep-failed` (`--check` being required for me to make Nix re-build, i.e. re-download, otherwise it would just return the path to the version which is already cached in my local nix store). And I also get the same hash as you:

```
checking outputs of '/nix/store/phi3c556swxdlibkgs0qzf7p4l89g043-ms-python-vscode-python-envs.vsix.drv'...
structuredAttrs is enabled

trying https://ms-python.gallery.vsassets.io/_apis/public/gallery/publisher/ms-python/extension/vscode-python-envs/1.33.2026051501/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed
100 12.05M 100 12.05M   0      0  1.64M      0   00:07   00:07          1.78M
note: keeping build directory "/nix/var/nix/builds/nix-2639985-2507473633/build"
error: hash mismatch in fixed-output derivation '/nix/store/phi3c556swxdlibkgs0qzf7p4l89g043-ms-python-vscode-python-envs.vsix.drv':
         specified: sha256-V5anlwzLt0V08HsO6TCBIUPD3VPhyohg7YnSc/1++GE=
            got:    sha256-V1JTjJo2dMfkZKxg0unQTCY2IxVEQ61Q6HuvrnBXkOM=
```

Seems to me that Microsoft replaced the VSIX being distributed, maybe because now a VSIX for another target architecture is distributed now when not mentioning a specific target architecture.

Nonetheless this should be fixed by #527062, where the extension is updated and the correct architecture-dependent VSIX will be downloaded for Linux & Darwin x64 & arm64.
