From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add SLSA Go releaser workflow
Date: Sat, 10 Jan 2026 11:15:09 +0000
Message-ID: <478702.rc2678567413@nixpkgs.nixlore.dev>
In-Reply-To: <478702.patch.204450b2bfbb@nixpkgs.nixlore.dev>
References: <478702@nixpkgs.nixlore.dev> <478702.patch.204450b2bfbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478702#discussion_r2678567413
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/go-ossf-slsa3-publish.yml b/.github/workflows/go-ossf-slsa3-publish.yml
> @@ -0,0 +1,38 @@
> [...]
> +  build:
> +    permissions:
> +      id-token: write # To sign.
> +      contents: write # To upload release assets.
> +      actions: read   # To read workflow path.
> +    uses: slsa-framework/slsa-github-generator/.github/workflows/builder_go_slsa3.yml@v1.4.0
> +    with:
> +      go-version: 1.17

The Go version 1.17 is outdated and has reached end of life. Go 1.17 was released in August 2021 and is no longer supported. Consider using a more recent version like 1.21 or later, or make this configurable based on the project's requirements.
```suggestion
      go-version: 1.21
```
