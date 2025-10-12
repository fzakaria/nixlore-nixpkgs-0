From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.bpg_proxmox: init at 0.84.1
Date: Sun, 12 Oct 2025 03:15:11 +0000
Message-ID: <447750.rc2423307589@nixpkgs.nixlore.dev>
In-Reply-To: <447750.patch.f26770b12e9a@nixpkgs.nixlore.dev>
References: <447750@nixpkgs.nixlore.dev> <447750.patch.f26770b12e9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447750#discussion_r2423307589
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/update-provider b/pkgs/applications/networking/cluster/terraform-providers/update-provider
> @@ -106,7 +106,15 @@ pushd "$(dirname "$0")" >/dev/null
> [...]
>  if [[ ${provider} =~ ^[^/]+/[^/]+$ ]]; then
>    homepage="https://registry.terraform.io/providers/${provider}"
> -  provider=$(basename "${provider}")
> +  unnamespaced=$(basename "${provider}")
> +  owner="$(jq -r ".${unnamespaced} // {} | .owner" providers.json)"
> +  if [[ "${owner}" == null || "${provider}" == "${owner}/${unnamespaced}" ]]; then
> +    # no namespace needed if the name wasn't taken by a provider of a different owner yet
> +    provider="${unnamespaced}"

The update script doesn't need to handle unnamespaced now?
