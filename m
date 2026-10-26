From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages / aggregateModules: Minor improvements post-module-signing
Date: Mon, 26 Oct 2026 00:48:50 +0000
Message-ID: <577219.rc4373165159@nixpkgs.nixlore.dev>
In-Reply-To: <577219.patch.4c2edecc43ff@nixpkgs.nixlore.dev>
References: <577219@nixpkgs.nixlore.dev> <577219.patch.4c2edecc43ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577219#discussion_r4373165159
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kmod/aggregator.nix b/pkgs/os-specific/linux/kmod/aggregator.nix

Adding `/lib/modules` to `pathsToLink` broke this if: now, `buildEnv` always creates `$out/lib/modules`, even when no modules tree contains one. This breaks kernels with `CONFIG_MODULES=n`.

```
error: builder for '/nix/store/4jj9s2xscz5bcq87v8hgxb9bx1d4svmj-linux-7.3-modules.drv' failed with exit code 1;
       last 5 log lines:
       > structuredAttrs is enabled
       > created 0 symlinks in user environment
       > structuredAttrs is enabled
       > kernel version is .
       > depmod: ERROR: Bad version passed .
```

I will try to send a fix.
