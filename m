From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.xcode: add 26
Date: Wed, 17 Sep 2025 12:15:15 +0000
Message-ID: <443493.rc2355316617@nixpkgs.nixlore.dev>
In-Reply-To: <443493.rc2355178430@nixpkgs.nixlore.dev>
References: <443493@nixpkgs.nixlore.dev> <443493.rc2355178430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443493#discussion_r2355316617
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/xcode/default.nix b/pkgs/os-specific/darwin/xcode/default.nix
> @@ -9,6 +9,7 @@ let
>      version: sha256:
>      let
>        xip = "Xcode_" + version + ".xip";
> +      versionNumber = lib.removeSuffix "_Universal" (lib.removeSuffix "_Apple_silicon" version);

Apple announced that macOS 26 will be the last version that supports Intel which means they will also eventually drop Xcode support for Intel. Historically the previous version of macOS has been supported for the first few patch releases of Xcode (Xcode 16.2 supports macOS 14, Xcode 15.2 supports macOS 13, Xcode 14.2 supports macOS 12, Xcode 13.2.1 supports macOS 11, Xcode 12.4 supports 10.15 - see https://xcodereleases.com) so if they keep following this pattern Xcode 27.2 will be the last Universal binary, starting 27.3 they will drop Universal builds and they *might* drop this suffix.

I hope the only suffixed versions are Xcode 26.0 - 27.2

In my opinion we can keep this solution right now and once they add one more complication make a refactor. If we feel strongly for a refactor I personally prefer doing a set so we can easily add arguments if needed in the future.

A quick non-breaking solution is renaming `version` to `build`/`name` or something along those lines, indicating that it includes the suffix.
