From: "lionello" <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ec2-metadata-fetcher: fail instead of fetch with invalid token
Date: Sun, 02 Aug 2026 08:16:08 +0000
Message-ID: <547362.rc3698369706@nixpkgs.nixlore.dev>
In-Reply-To: <547362.rc3698274246@nixpkgs.nixlore.dev>
References: <547362@nixpkgs.nixlore.dev> <547362.rc3698274246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547362#discussion_r3698369706
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/ec2-metadata-fetcher.sh b/nixos/modules/virtualisation/ec2-metadata-fetcher.sh
> @@ -57,13 +57,32 @@ if [ "$IMDS_TOKEN" == "" ]; then
> [...]
>    sleep 1
> +  # The token we already hold can itself be the problem: IMDS may hand out a
> +  # token that then only yields 401s. Get a fresh one before trying again.
> +  # Skipped when we never obtained a token, since we are then validating the
> +  # token-less (IMDSv1) path, which the loop above already gave up on.
> +  if [ -n "$IMDS_TOKEN" ] && token=$(get_imds_token "$IMDS_BASE_URL"); then
> +    IMDS_TOKEN=$token
> +  fi

Done for consistency, but not required for correctness, since bash won't split the value.
