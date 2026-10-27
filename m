From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akeyless: init at 1.143.0
Date: Tue, 27 Oct 2026 16:44:07 +0000
Message-ID: <518105.rc4391502672@nixpkgs.nixlore.dev>
In-Reply-To: <518105.patch.3679c4038a97@nixpkgs.nixlore.dev>
References: <518105@nixpkgs.nixlore.dev> <518105.patch.3679c4038a97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518105#discussion_r4391502672
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ak/akeyless/package.nix b/pkgs/by-name/ak/akeyless/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +      url = "https://download.akeyless.io/Akeyless_Artifacts/MacOS/CLI/akeyless-arm";
> +      hash = "sha256-OaAO9y2G+5Q4y3Cjpm4aYyD/M6OAU8fpReVh5IJpzsw=";
> +    };
> +    x86_64-linux = {
> +      url = "https://download.akeyless.io/Akeyless_Artifacts/Linux/CLI/akeyless";
> +      hash = "sha256-4KsH8YWPGhot3XyvVJFStRj5A8FYhpDEsnpgqU6JhIY=";
> +    };
> +  };

- Why exclude `aarch64-linux` although it's supported? The docs list a Linux ARM binary (`cli-linux-arm64`).
- You should remove `x86_64-darwin`: support has been dropped on master (see the [26.11 release notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2611.section.md)).
- The download URLs do not match what's in the [docs](https://docs.akeyless.io/docs/cli), and they don't target a specific version. That's why the package is already broken: `download.akeyless.io/…/Linux/CLI/akeyless` now serves 1.155.0, while the hashes here are for 1.143.0. They exactly match `https://akeyless-cli.s3.us-east-2.amazonaws.com/cli/1.143.0/cli-linux-amd64`, so the fetch fails with a hash mismatch. The package is unfree, so Hydra doesn't build it and there's no binary cache. Every user downloads from upstream, so this breaks on every upstream release, and permanently on stable branches.

Replacing `latest` with an exact version in the docs' URLs works, e.g. `https://akeyless-cli.s3.us-east-2.amazonaws.com/cli/1.155.0/cli-linux-amd64`. Only the suffix and hash differ per platform; the URL is built in `src` (L36-38).

```suggestion
  srcs = {
    x86_64-linux = {
      suffix = "linux-amd64";
      hash = "sha256-MO+UDcaDO6UarsTsFBCD2AW1pdpQMqhOTm0dMUTGHWw=";
    };
    aarch64-linux = {
      suffix = "linux-arm64";
      hash = "sha256-mLQc7z/I+VUCc549V40hcO1fjjo5ljCd/NXwbvkEVC8=";
    };
    aarch64-darwin = {
      suffix = "darwin-arm64";
      hash = "sha256-lAPrgVemdiS78XyZRF03bzzKlt3q+Ka5vgeS9tMPZSk=";
    };
  };

  source =
    srcs.${stdenvNoCC.hostPlatform.system}
      or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
```
