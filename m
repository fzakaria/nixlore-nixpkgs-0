From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuple: init at 3.2.0
Date: Tue, 21 Apr 2026 01:13:57 +0000
Message-ID: <495506.rc3114489608@nixpkgs.nixlore.dev>
In-Reply-To: <495506.patch.e651161184c8@nixpkgs.nixlore.dev>
References: <495506@nixpkgs.nixlore.dev> <495506.patch.e651161184c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495506#discussion_r3114489608
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuple/update.sh b/pkgs/by-name/tu/tuple/update.sh
> @@ -0,0 +1,111 @@
> [...]
> +
> +  DARWIN_VERSION="$(darwin_version <<<"${DARWIN_DATA}")"
> +  AARCH64_LINUX_VERSION="$(linux_version <<<"${AARCH64_LINUX_DATA}")"
> +  X86_64_LINUX_VERSION="$(linux_version <<<"${X86_64_LINUX_DATA}")"
> +
> +  DARWIN_URL="$(darwin_url <<<"${DARWIN_DATA}")"
> +  AARCH64_LINUX_URL="$(linux_url <<<"${AARCH64_LINUX_DATA}")"
> +  X86_64_LINUX_URL="$(linux_url <<<"${X86_64_LINUX_DATA}")"

```suggestion
  AARCH64_LINUX_URL="$(jq --raw-output '.url' <<<"${AARCH64_LINUX_DATA}")"
  X86_64_LINUX_URL="$(jq --raw-output '.url' <<<"${X86_64_LINUX_DATA}")"
```
