From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devpi-server: 6.15.0 -> 6.17.0
Date: Tue, 17 Feb 2026 21:50:26 +0000
Message-ID: <469865.rc2819248161@nixpkgs.nixlore.dev>
In-Reply-To: <469865.rc2819030673@nixpkgs.nixlore.dev>
References: <469865@nixpkgs.nixlore.dev> <469865.rc2819030673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469865#discussion_r2819248161
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/devpi-server/default.nix b/pkgs/development/tools/devpi-server/default.nix
> @@ -42,7 +43,7 @@ buildPythonApplication rec {
>      owner = "devpi";
>      repo = "devpi";
>      rev = "server-${version}";

Change rev to tag here the error you get is because of this. @con-f-use 
```nix
changelog = "https://github.com/devpi/devpi/blob/${finalAttrs.src.tag}/server/CHANGELOG";
```
You changed it here but not in src that's why
