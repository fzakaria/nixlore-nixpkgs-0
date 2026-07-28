From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-language-server: use tag instead of rev
Date: Tue, 28 Jul 2026 19:06:00 +0000
Message-ID: <436061.rc3668445155@nixpkgs.nixlore.dev>
In-Reply-To: <436061.rc2295066525@nixpkgs.nixlore.dev>
References: <436061@nixpkgs.nixlore.dev> <436061.rc2295066525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436061#discussion_r3668445155
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcp-language-server/package.nix b/pkgs/by-name/mc/mcp-language-server/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "mcp-language-server";
> +  version = "0.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "isaacphi";
> +    repo = "mcp-language-server";
> +    rev = "v${finalAttrs.version}";

Applied, thanks — though the situation changed while this sat.

`mcp-language-server` was independently packaged and merged to master in the meantime (404daf6a437d, 2026-01-22, by @fayash), so the init in this PR is redundant and no longer applies. Rather than leave your suggestion unaddressed, I have rebased this branch onto current master and repurposed the PR to just the change you asked for, against the package that actually exists:

```
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
```

PR retitled to `mcp-language-server: use tag instead of rev` to match the new scope.

Verified: `nix-build -A mcp-language-server` succeeds and resolves to `/nix/store/pxai8rk9f4iar2srqkmyhgbpzzg9k2pz-mcp-language-server-0.1.1`, which is substituted straight from cache.nixos.org — i.e. the derivation is bit-identical to what Hydra built from master, confirming this is a pure metadata/clarity change with no rebuild. Binary smoke-tested (`--help` works).

Also checked while here: `v0.1.1` is still the latest upstream tag, and master's `license = lib.licenses.bsd3` is correct (my original init had MIT, which was wrong).
