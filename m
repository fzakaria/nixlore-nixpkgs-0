From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcping-rs: init at 1.2.18
Date: Thu, 17 Jul 2025 05:37:07 +0000
Message-ID: <425909.rc2212317933@nixpkgs.nixlore.dev>
In-Reply-To: <425909.patch.3d0a214d1e98@nixpkgs.nixlore.dev>
References: <425909@nixpkgs.nixlore.dev> <425909.patch.3d0a214d1e98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425909#discussion_r2212317933
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tc/tcping-rs/package.nix b/pkgs/by-name/tc/tcping-rs/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "TCP Ping (tcping) Utility for Port Reachability.";
> +    homepage = "https://github.com/lvillis/tcping-rs";
> +    license = licenses.mit;
> +  };

```suggestion
  meta = {
    description = "TCP Ping (tcping) Utility for Port Reachability.";
    homepage = "https://github.com/lvillis/tcping-rs";
    license = lib.licenses.mit;
    mainProgram = "tcping";
  };
```
1. `with lib` is generally discouraged in Nixpkgs
2. Too empty `meta`:
  a. the code compiles to a single executable, so it must be set as `mainProgram`
  b. you must add maintainers: yourself (highly preferably; if you're not in `maintainers/maintainer-list.nix`, add yourself in a separate commit (within this PR, not in a new PR!) that precedes new content) and/or other willing folks
