From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.eaf: init at 0-unstable-2025-07-26
Date: Thu, 31 Jul 2025 09:29:04 +0000
Message-ID: <426156.rc2244854489@nixpkgs.nixlore.dev>
In-Reply-To: <426156.patch.417827da0361@nixpkgs.nixlore.dev>
References: <426156@nixpkgs.nixlore.dev> <426156.patch.417827da0361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426156#discussion_r2244854489
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-application-framework/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-application-framework/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +  # Sub-applications in the framework
> +  enabledApps ? [ ],
> +}:
> +
> +let
> +
> +  appPythonDeps = builtins.map (item: item.passthru.pythonDeps) enabledApps;
> +  appOtherDeps = builtins.map (item: item.passthru.otherDeps) enabledApps;

```suggestion
  appPythonDeps = builtins.map (item: item.pythonDeps) enabledApps;
  appOtherDeps = builtins.map (item: item.otherDeps) enabledApps;
```

`passthru` is not necessary here.
