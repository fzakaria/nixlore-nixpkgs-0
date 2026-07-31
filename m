From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stirling-pdf: 2.10.1 -> 2.14.2
Date: Fri, 31 Jul 2026 10:10:21 +0000
Message-ID: <547458.rc3689675450@nixpkgs.nixlore.dev>
In-Reply-To: <547458.patch.da1cbfb3861d@nixpkgs.nixlore.dev>
References: <547458@nixpkgs.nixlore.dev> <547458.patch.da1cbfb3861d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547458#discussion_r3689675450
X-GitHub-Login: TomaSajt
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

At this point just make a `.patch` file for it, this is too noisy to be in the main `package.nix` file.
