From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add SLSA Go releaser workflow
Date: Sat, 10 Jan 2026 11:15:09 +0000
Message-ID: <478702.rc2678567421@nixpkgs.nixlore.dev>
In-Reply-To: <478702.patch.204450b2bfbb@nixpkgs.nixlore.dev>
References: <478702@nixpkgs.nixlore.dev> <478702.patch.204450b2bfbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478702#discussion_r2678567421
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/go-ossf-slsa3-publish.yml b/.github/workflows/go-ossf-slsa3-publish.yml
> @@ -0,0 +1,38 @@
> [...]
> +  #       See format in https://github.com/slsa-framework/slsa-github-generator/blob/main/internal/builders/go/README.md#configuration-file
> +  #=========================================================================================================================================
> +  build:
> +    permissions:
> +      id-token: write # To sign.
> +      contents: write # To upload release assets.
> +      actions: read   # To read workflow path.
> +    uses: slsa-framework/slsa-github-generator/.github/workflows/builder_go_slsa3.yml@v1.4.0

The workflow references a specific version (v1.4.0) of the slsa-github-generator. While pinning versions is a good security practice, v1.4.0 was released in early 2023 and there may be newer versions available with bug fixes and improvements. Consider checking if a more recent version should be used, or document the reason for using this specific version.
```suggestion
    uses: slsa-framework/slsa-github-generator/.github/workflows/builder_go_slsa3.yml@v2.0.0
```
