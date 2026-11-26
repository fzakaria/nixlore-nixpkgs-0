From: "dmitmel" <dmitmel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: restic: fusermount not found in $PATH
Date: Thu, 26 Nov 2026 00:42:13 +0000
Message-ID: <582550.c7179029005@nixpkgs.nixlore.dev>
In-Reply-To: <582550@nixpkgs.nixlore.dev>
References: <582550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582550#issuecomment-7179029005
X-GitHub-Login: dmitmel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be somewhat worked around by adding the following to your Nix config:
```nix
{
  security.wrappers.fusermount =
    let
      attrsToCopy = builtins.attrNames (
        removeAttrs (options.security.wrappers.type.getSubOptions [ ]) [
          "_module"
          "program"
        ]
      );
    in
    lib.getAttrs attrsToCopy config.security.wrappers.fusermount3;
}
```
