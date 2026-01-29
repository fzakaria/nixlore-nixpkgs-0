From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprshutdown: 0-unstable-2026-01-27 -> 0.1.0
Date: Thu, 29 Jan 2026 23:23:10 +0000
Message-ID: <485153.rc2743938785@nixpkgs.nixlore.dev>
In-Reply-To: <485153.patch.055b5a79e4ff@nixpkgs.nixlore.dev>
References: <485153@nixpkgs.nixlore.dev> <485153.patch.055b5a79e4ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485153#discussion_r2743938785
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprshutdown/package.nix b/pkgs/by-name/hy/hyprshutdown/package.nix
> @@ -44,10 +44,7 @@ gcc15Stdenv.mkDerivation (finalAttrs: {
>    ];

> It may be in our interest to add a passthrough test to check the version, but there isn't an easy way to get that right now (requires parsing --help), so I haven't bothered to do it yet.

From the first paragraph of `verionCheckHook`, it's also an intended use case:
https://github.com/NixOS/nixpkgs/blob/master/doc/hooks/versionCheckHook.section.md#versioncheckhook-versioncheckhook

```suggestion
  ];
  
  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];
  versionCheckProgramArgs = "--help";
```

I think it's better to use `versionCheckHook` than `passthru.tests.version` when the build is fast, but for longer builds, the cost of a failure caused by a version mismatch is higher. It's more likely if the check is ran when it is "built into" the package rather than when you explicitly need to build `hyprshutdown.tests`.
We can remove the `passthru.tests` in favor of this.
