From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: split out modular services options to a separate section
Date: Wed, 08 Jul 2026 15:03:52 +0000
Message-ID: <519015.rc3545062258@nixpkgs.nixlore.dev>
In-Reply-To: <519015.patch.336f623d78a7@nixpkgs.nixlore.dev>
References: <519015@nixpkgs.nixlore.dev> <519015.patch.336f623d78a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519015#discussion_r3545062258
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/modular-services-bundled.nix b/pkgs/top-level/modular-services-bundled.nix

Doesn't support package sets yet (and `genAttrs` is vaguely a code smell).

I feel like an attrset literal would be the right kind of boilerplate, because it's easy enough to write, yet flexible with what it can do.

```suggestion
pkgs:
# A list of all packages that define service modules, used for documentation rendering.
# Pairs *attribute path* to package that defines it.
# E.g. "pythonPackages.foo" = pkgs.pythonPackages.foo;
{
  "ghostunnel" = pkgs.ghostunnel;
  "ktls-utils" = pkgs.ktls-utils;
  "php" = pkgs.php;
  "snid" = pkgs.snid;
}
```
