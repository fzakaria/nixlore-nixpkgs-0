From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-proxy: init at 1.0.0
Date: Fri, 12 Jun 2026 21:55:53 +0000
Message-ID: <530918.rc3406431139@nixpkgs.nixlore.dev>
In-Reply-To: <530918.patch.dfb51b5a0f23@nixpkgs.nixlore.dev>
References: <530918@nixpkgs.nixlore.dev> <530918.patch.dfb51b5a0f23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530918#discussion_r3406431139
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-proxy/package.nix b/pkgs/by-name/st/stalwart-proxy/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  __structuredAttrs = true;
> +  __darwinAllowLocalNetworking = true;
> +  cargoHash = "sha256-JXKqLM9rosaeCQP+UnY49FI6dpTEfd//jUhTEHoeKqU=";
> +  doCheck = true;
> +  # `Result::unwrap()` on an `Err` value: Tls("platform verifier: unexpected error: No CA certificates were loaded from the system")
> +  nativeCheckInputs = with pkgs; [
> +    cacert
> +  ];

```suggestion
  nativeCheckInputs = [
    cacert
  ];
```

Add `cacert` to the attrset at the top of the file
