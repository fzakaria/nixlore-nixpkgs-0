From: "shaunren" <shaunren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tinyauth: add enableUnixSocket option
Date: Sun, 03 May 2026 21:11:32 +0000
Message-ID: <516128.rc3178778759@nixpkgs.nixlore.dev>
In-Reply-To: <516128.patch.cdeb027c6969@nixpkgs.nixlore.dev>
References: <516128@nixpkgs.nixlore.dev> <516128.patch.cdeb027c6969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516128#discussion_r3178778759
X-GitHub-Login: shaunren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tinyauth.nix b/nixos/modules/services/security/tinyauth.nix
> @@ -181,6 +200,8 @@ in
>          User = cfg.user;
>          Group = cfg.group;
>          WorkingDirectory = cfg.dataDir;
> +        RuntimeDirectory = lib.mkIf cfg.enableUnixSocket "tinyauth";
> +        RuntimeDirectoryMode = lib.mkIf cfg.enableUnixSocket "750";

```suggestion
        RuntimeDirectory = mkIf cfg.enableUnixSocket "tinyauth";
        RuntimeDirectoryMode = mkIf cfg.enableUnixSocket "750";
```
