From: "lasandell" <lasandell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vscode-extensions.anthropic.claude-code
Date: Fri, 26 Dec 2025 15:21:04 +0000
Message-ID: <472771.c3693007279@nixpkgs.nixlore.dev>
In-Reply-To: <472771@nixpkgs.nixlore.dev>
References: <472771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472771#issuecomment-3693007279
X-GitHub-Login: lasandell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has happened before, see #464202. Problem seems to be that the Extension Marketplace doesn't have immutable versions, and Anthropic frequently updates published versions of their extension rather than creating a new version (See "Version History" tab [here](https://marketplace.visualstudio.com/items?itemName=anthropic.claude-code)). Not sure there's a good long term fix. You can override it in your config with the latest hash as follows:

```nix
(vscode-with-extensions.override {
    vscodeExtensions = with pkgs.vscode-extensions; [
      (anthropic.claude-code.overrideAttrs (old: rec {
        version = "2.0.75";
        src = pkgs.fetchurl {
          url = "https://anthropic.gallery.vsassets.io/_apis/public/gallery/publisher/anthropic/extension/claude-code/${version}/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage";
          name = "anthropic.claude-code-${version}.zip";
          hash = "sha256-nHZCEEWEgBdxAzpLFkQsTwNPx3JxuwhgwxKgW8LJ450=";
        };
      }))
    ];
})
```
