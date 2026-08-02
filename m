From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ec2-metadata-fetcher: fail instead of fetch with invalid token
Date: Sun, 02 Aug 2026 07:39:02 +0000
Message-ID: <547362.rc3698274270@nixpkgs.nixlore.dev>
In-Reply-To: <547362.patch.da8e77655bc9@nixpkgs.nixlore.dev>
References: <547362@nixpkgs.nixlore.dev> <547362.patch.da8e77655bc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547362#discussion_r3698274270
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/ec2-metadata-fetcher.sh b/nixos/modules/virtualisation/ec2-metadata-fetcher.sh
> @@ -57,13 +57,32 @@ if [ "$IMDS_TOKEN" == "" ]; then
> [...]
> +  fi
>  done
>  
> +if [ "$imds_validated" == "" ]; then
> +  # Do not fall through to fetching metadata we know we cannot read: every
> +  # request would fail, nothing would be written to $metaDir, and the unit
> +  # would still report success, silently dropping the instance's user data.
> +  echo "failed to access the EC2 instance metadata service; giving up." >&2

The final failure message would be more actionable if it included the endpoint that was being validated, so operators can immediately tell whether IPv4 vs IPv6 was selected (and what URL was unreachable/401ing).
