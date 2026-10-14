From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cloudquery plugins architecture
Date: Wed, 14 Oct 2026 11:06:20 +0000
Message-ID: <573125.rc4269963567@nixpkgs.nixlore.dev>
In-Reply-To: <573125.patch.37f53dcfa006@nixpkgs.nixlore.dev>
References: <573125@nixpkgs.nixlore.dev> <573125.patch.37f53dcfa006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573125#discussion_r4269963567
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudquery/package.nix b/pkgs/by-name/cl/cloudquery/package.nix
> @@ -5,58 +5,230 @@
> [...]
> +              name = "cloudquery-test-config.yaml";
> +              dontUnpack = true;
> +              buildPhase = ''
> +                cat > config.yaml <<'EOF'
> +kind: source
> +spec:
> +  name: aws
> +  path: "${awsPlugin}/bin/cloudquery-source-aws"

To actually check that the variable is passed correctly

```suggestion
  path: "''${NIX_CQ_PLUGINS}/cloudquery-source-aws"
```
