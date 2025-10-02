From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flow-state: init at 1.0.3
Date: Thu, 02 Oct 2025 20:19:54 +0000
Message-ID: <448005.rc2399965673@nixpkgs.nixlore.dev>
In-Reply-To: <448005.patch.6fb516bb8dba@nixpkgs.nixlore.dev>
References: <448005@nixpkgs.nixlore.dev> <448005.patch.6fb516bb8dba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448005#discussion_r2399965673
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flow-state/package.nix b/pkgs/by-name/fl/flow-state/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "flow_state";
> +  version = "1.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "Stan-breaks";
> +    repo = pname;
> +    rev = "v1.0.3";

```suggestion
    tag = "v${finalAttrs.version}";
```
If the comment about the version mismatch has a reason, then we can keep the `"v1.0.3"`
But we should change `rev` for `tag` anyway
