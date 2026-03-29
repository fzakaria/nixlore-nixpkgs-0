From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcdreforged: fix build
Date: Sun, 29 Mar 2026 05:54:49 +0000
Message-ID: <504572.rc3005756993@nixpkgs.nixlore.dev>
In-Reply-To: <504572.patch.e01d65753bf7@nixpkgs.nixlore.dev>
References: <504572@nixpkgs.nixlore.dev> <504572.patch.e01d65753bf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504572#discussion_r3005756993
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mcdreforged/default.nix b/pkgs/development/python-modules/mcdreforged/default.nix
> @@ -1,33 +1,32 @@
> [...]
>    resolvelib,
>    ruamel-yaml,
> +  setuptools,
>    typing-extensions,
> -  pathspec,
> -  pytestCheckHook,
>    versionCheckHook,
> -  nix-update-script,

Alphabetical order might be more easy, but we should probably keep some of the common conventions, like putting `lib` first and keeping native dependencies, hooks, helpers, and runtime dependencies in their own sections.
```
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  pytestCheckHook,
  versionCheckHook,
  setuptools,

  colorama,
  colorlog,
  packaging,
  parse,
  pathspec,
  prompt-toolkit,
  psutil,
  requests,
  resolvelib,
  ruamel-yaml,
  typing-extensions,

```
