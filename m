From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode-desktop: let it find zed-editor
Date: Wed, 04 Mar 2026 08:53:56 +0000
Message-ID: <493253.c3996142542@nixpkgs.nixlore.dev>
In-Reply-To: <493253@nixpkgs.nixlore.dev>
References: <493253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493253#issuecomment-3996142542
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will close this issue, as there doesn't seem to be a consensus about how to address the problem, and fixing it downstream is as easy as including this module:

```nix
{pkgs, ...}: {
  environment.systemPackages = [
    (pkgs.writeShellScriptBin "zed" ''zeditor "$@"'')
  ];
}
```

Hopefully upstream OpenCode will fix it and we'll be able to remove the hack some day.
