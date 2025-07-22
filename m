From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.Slint.slint: init at 1.12.1
Date: Tue, 22 Jul 2025 10:34:25 +0000
Message-ID: <427177.c3102149592@nixpkgs.nixlore.dev>
In-Reply-To: <427177@nixpkgs.nixlore.dev>
References: <427177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427177#issuecomment-3102149592
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it's the same as deleting everything in the /bin directory and then putting a compatible LSP binary here. The slint-lsp is automatically updated by the bot, and most VS Code extensions are, too, so it's probably okay to symlink the binary, but I'm not sure if it's the best thing to do

```nix
{
  lib,
  vscode-utils,
  slint-lsp,
}:

vscode-utils.buildVscodeMarketplaceExtension {
  mktplcRef = {
    name = "slint";
    publisher = "Slint";
    version = "1.12.1";
    sha256 = "LqnJQIjiN/KVL40RD21mGUpC7TbVdLmG/u4pKRVlHzs=";
  };
  postInstall = ''
    rm -r $out/$installPrefix/bin
    ln -s ${slint-lsp}/bin $out/$installPrefix/bin
  '';
  meta = {
    changelog = "https://github.com/slint-ui/slint/blob/master/CHANGELOG.md";
    description = "Visual Studio Code extension for the Slint language, featuring auto-completion, go-to definition, refactoring, syntax coloration, and a live preview and editing of Slint GUIs";
    downloadPage = "https://marketplace.visualstudio.com/items?itemName=Slint.slint";
    homepage = "https://github.com/slint-ui/slint/tree/master/editors/vscode";
    license = lib.licenses.gpl3Only;
  };
}
```
