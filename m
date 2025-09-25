From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: add missing `itsdangerous` dependency
Date: Thu, 25 Sep 2025 19:18:06 +0000
Message-ID: <446013.c3335605779@nixpkgs.nixlore.dev>
In-Reply-To: <446013@nixpkgs.nixlore.dev>
References: <446013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446013#issuecomment-3335605779
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meantime, to fix the issue, you can do something like

```nix
package = pkgs.open-webui.overridePythonAttrs (oldAttrs: {
  dependencies = oldAttrs.dependencies ++ [
    pkgs.python3Packages.itsdangerous
  ];
});
```
