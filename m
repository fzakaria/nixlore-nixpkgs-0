From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dingtalk: init linux at 8.1.0.6021101 and darwin at 8.2.10
Date: Fri, 03 Oct 2025 14:05:19 +0000
Message-ID: <431371.rc2402062361@nixpkgs.nixlore.dev>
In-Reply-To: <431371.patch.1d7eb31f9c3f@nixpkgs.nixlore.dev>
References: <431371@nixpkgs.nixlore.dev> <431371.patch.1d7eb31f9c3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431371#discussion_r2402062361
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dingtalk/update.sh b/pkgs/by-name/di/dingtalk/update.sh
> @@ -0,0 +1,65 @@
> [...]
> +
> +# Darwin x86_64 (Intel)
> +DARWIN_X86_64_URL="https://dtapp-pub.dingtalk.com/dingtalk-desktop/mac_dmg/Release/DingTalk_v${MAC_VERSION}_universal.dmg"
> +DARWIN_X86_64_HASH="sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="
> +
> +# Convert hashes to SRI format
> +LINUX_AARCH64_HASH=$(nix hash to-sri --type sha256 "$LINUX_AARCH64_HASH")
> +LINUX_X86_64_HASH=$(nix hash to-sri --type sha256 "$LINUX_X86_64_HASH")

Add `--extra-experimental-features nix-command` in the spirit of #421823.
