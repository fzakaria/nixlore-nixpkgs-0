From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuple: init at 3.2.0
Date: Tue, 21 Apr 2026 01:14:46 +0000
Message-ID: <495506.rc3114492709@nixpkgs.nixlore.dev>
In-Reply-To: <495506.patch.e651161184c8@nixpkgs.nixlore.dev>
References: <495506@nixpkgs.nixlore.dev> <495506.patch.e651161184c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495506#discussion_r3114492709
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuple/update.sh b/pkgs/by-name/tu/tuple/update.sh
> @@ -0,0 +1,111 @@
> [...]
> +
> +  DARWIN_DATA="$(darwin_data)"
> +  AARCH64_LINUX_DATA="$(linux_data arm64)"
> +  X86_64_LINUX_DATA="$(linux_data x86_64)"
> +
> +  DARWIN_VERSION="$(darwin_version <<<"${DARWIN_DATA}")"
> +  AARCH64_LINUX_VERSION="$(linux_version <<<"${AARCH64_LINUX_DATA}")"
> +  X86_64_LINUX_VERSION="$(linux_version <<<"${X86_64_LINUX_DATA}")"

```suggestion
  AARCH64_LINUX_VERSION="$(jq --raw-output '.version | ltrimstr("v") | gsub("_"; "-")' <<<"${AARCH64_LINUX_DATA}")"
  X86_64_LINUX_VERSION="$(jq --raw-output '.version | ltrimstr("v") | gsub("_"; "-")' <<<"${X86_64_LINUX_DATA}")"
```
