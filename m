From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quickjs: 2025-09-13-2 -> 2026-06-04, unmark as insecure
Date: Mon, 27 Jul 2026 08:21:57 +0000
Message-ID: <545059.rc3655489368@nixpkgs.nixlore.dev>
In-Reply-To: <545059.patch.13bee6d6ed6c@nixpkgs.nixlore.dev>
References: <545059@nixpkgs.nixlore.dev> <545059.patch.13bee6d6ed6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545059#discussion_r3655489368
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/quickjs/default.nix b/pkgs/development/python-modules/quickjs/default.nix
> @@ -24,7 +24,15 @@ buildPythonPackage rec {
> [...]
> -  patches = [ ./0001-Update-for-QuickJS-2025-04-26-release.patch ];
> +  patches = [
> +    ./0001-Update-for-QuickJS-2025-04-26-release.patch
> +    # Refreshes two stale resource-limit test expectations for the newer quickjs
> +    # nixpkgs de-vendors in — both limits stay enforced: the out-of-memory
> +    # message is now `InternalError: out of memory` (was `null`), and the
> +    # stack-overflow guard fires deeper, so the recursion-depth test needs 3000
> +    # to overflow (500, then 1500 from 0001, no longer do on aarch64-linux).

```suggestion
    # Refreshes two stale resource-limit test expectations for the newer quickjs nixpkgs de-vendors
```
