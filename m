From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pdfding: init
Date: Wed, 21 Jan 2026 08:27:58 +0000
Message-ID: <481927.rc2711475154@nixpkgs.nixlore.dev>
In-Reply-To: <481927.patch.364039cf2804@nixpkgs.nixlore.dev>
References: <481927@nixpkgs.nixlore.dev> <481927.patch.364039cf2804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481927#discussion_r2711475154
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1213,6 +1213,10 @@ in
>    pass-secret-service = runTest ./pass-secret-service.nix;
>    password-option-override-ordering = runTest ./password-option-override-ordering.nix;
>    patroni = handleTestOn [ "x86_64-linux" ] ./patroni.nix { };
> +  pdfding-basic = runTest ./web-apps/pdfding/basic.nix;
> +  pdfding-e2e = runTest ./web-apps/pdfding/e2e.nix;
> +  pdfding-minio = runTest ./web-apps/pdfding/minio.nix;
> +  pdfding-postgres = runTest ./web-apps/pdfding/postgres.nix;

How about we make one `pdfding` that contains all tests and recurse into that attrset? This way, we could do `nix-build -A nixosTests.pdfding` to run all of them.
