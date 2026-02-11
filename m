From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.desktop_notifications: Add Darwin platforms
Date: Wed, 11 Feb 2026 18:49:15 +0000
Message-ID: <478305.rc2794902528@nixpkgs.nixlore.dev>
In-Reply-To: <478305.patch.11f4e50e2dca@nixpkgs.nixlore.dev>
References: <478305@nixpkgs.nixlore.dev> <478305.patch.11f4e50e2dca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478305#discussion_r2794902528
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nushell-plugin-desktop_notifications/package.nix b/pkgs/by-name/nu/nushell-plugin-desktop_notifications/package.nix

This might be needed to fix the build failure https://github.com/NixOS/nixpkgs/pull/478305/#issuecomment-3886223480. 
```suggestion

  env = {
    LIBCLANG_PATH = lib.optionalString hostPlatform.isDarwin "${lib.getLib llvmPackages.libclang}/lib";
  };
```

I got this from https://github.com/NixOS/nixpkgs/blob/8bf3d93e95ff34696dc320ec0ad8d7dfef0311ae/pkgs/by-name/af/affine/package.nix#L140
