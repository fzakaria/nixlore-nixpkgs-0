From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sieve-editor-gui: Pin nodejs to nodejs22
Date: Fri, 23 Jan 2026 09:16:34 +0000
Message-ID: <477694.rc2720367855@nixpkgs.nixlore.dev>
In-Reply-To: <477694.patch.2b76436a65d2@nixpkgs.nixlore.dev>
References: <477694@nixpkgs.nixlore.dev> <477694.patch.2b76436a65d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477694#discussion_r2720367855
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sieve-editor-gui/package.nix b/pkgs/by-name/si/sieve-editor-gui/package.nix
> @@ -32,6 +33,8 @@ buildNpmPackage {
>    pname = "sieve-editor-gui";
>    version = "0.6.1-unstable-2025-03-12";
>  
> +  nodejs = nodejs_22;

As mentioned above, adding a comment would be nice.
This is especially good if you are concerned about having a workaround in the package for long term. When it's fixed, we can find redundand workarounds and remove these nodejs pins.

```suggestion
  # npm dependency install fails with nodejs_24: https://github.com/NixOS/nixpkgs/issues/474535
  nodejs = nodejs_22;
```
