From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netwatch: init at 0.25.4
Date: Sun, 31 May 2026 10:33:24 +0000
Message-ID: <526280.rc3330060549@nixpkgs.nixlore.dev>
In-Reply-To: <526280.patch.7e6e6d9b4960@nixpkgs.nixlore.dev>
References: <526280@nixpkgs.nixlore.dev> <526280.patch.7e6e6d9b4960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526280#discussion_r3330060549
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netwatch/package.nix b/pkgs/by-name/ne/netwatch/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  cargoHash = "sha256-+sb6c75cfgtrzEVfkgI3/cdBjc+s4SF0Q2NZ+fr1AIo=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ libpcap ];
> +
> +  doCheck = true;
> +  nativeCheckInputs = [ versionCheckHook ];

fixes darwin build
```suggestion
  nativeCheckInputs = [ versionCheckHook ];
  
  __darwinAllowLocalNetworking = true;
```
