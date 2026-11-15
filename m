From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-mcp-server: init at 0.0.60
Date: Sun, 15 Nov 2026 11:37:00 +0000
Message-ID: <512939.rc4578195271@nixpkgs.nixlore.dev>
In-Reply-To: <512939.patch.1161c24a5e17@nixpkgs.nixlore.dev>
References: <512939@nixpkgs.nixlore.dev> <512939.patch.1161c24a5e17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512939#discussion_r4578195271
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubernetes-mcp-server/package.nix b/pkgs/by-name/ku/kubernetes-mcp-server/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-btFtMO0+cIJ44cHMYLUrYMpamBhuiLgxCf8gzEXYCHs=";
> +  };
> +
> +  vendorHash = "sha256-JlbkmVa1CbfybU2554p0yuf1NsSqx3ZohZCcWpoFWgo=";
> +
> +  subPackages = [ "cmd/kubernetes-mcp-server" ];
> +

Using `subPackages` would also limit the tests as far as I'm aware. You could still run the full repo tests, or at least the ones runnable in the sandbox:

```suggestion

    checkPhase = ''
      runHook preCheck
      export GOFLAGS=''${GOFLAGS//-trimpath/}
      # Kiali discovery tests assume DNS failures are not temporary, unlike in the sandbox.
      go test $checkFlags -skip '^TestHasKiali_DiscoverFromCR$' $(
        go list ./... |
        # Starts an envtest control plane and downloads its binaries.
        grep -v '/pkg/mcp$'
      )
      runHook postCheck
    '';

```
