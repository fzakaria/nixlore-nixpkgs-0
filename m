From: "barrelful" <barrelful@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stirling-pdf: 2.10.1 -> 2.14.2
Date: Fri, 31 Jul 2026 11:52:37 +0000
Message-ID: <547458.rc3690225826@nixpkgs.nixlore.dev>
In-Reply-To: <547458.rc3689675450@nixpkgs.nixlore.dev>
References: <547458@nixpkgs.nixlore.dev> <547458.rc3689675450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547458#discussion_r3690225826
X-GitHub-Login: barrelful
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stirling-pdf/package.nix b/pkgs/by-name/st/stirling-pdf/package.nix
> @@ -35,36 +38,98 @@ assert isDesktopVariant -> !buildWithFrontend;
> [...]
> +
> +      # This test performs a real DNS lookup, which is unavailable in the Nix sandbox.
> +      substituteInPlace app/proprietary/src/test/java/stirling/software/proprietary/cluster/s3/S3ClientsTest.java \
> +        --replace-fail \
> +          '    void validateEndpointHost_publicAwsHost_passes() {' \
> +          '    @org.junit.jupiter.api.Disabled("requires DNS access")
> +    void validateEndpointHost_publicAwsHost_passes() {'
> +  ''

Moved the three sandbox-incompatible test annotations into skip-sandbox-incompatible-tests.patch in a0c354a36250. package.nix postPatch now only contains the short desktop updater substitution. Revalidated with patch dry-run, nixfmt, nix-build -A stirling-pdf, and nix-build -A stirling-pdf-desktop; both packaged JAR manifests report 2.14.2.
