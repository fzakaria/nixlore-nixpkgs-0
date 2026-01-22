From: "ptarjan" <ptarjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] watchman: 2025.10.13.00 -> 2026.01.19.00
Date: Thu, 22 Jan 2026 07:10:41 +0000
Message-ID: <481833.rc2715603621@nixpkgs.nixlore.dev>
In-Reply-To: <481833.rc2715307260@nixpkgs.nixlore.dev>
References: <481833@nixpkgs.nixlore.dev> <481833.rc2715307260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481833#discussion_r2715603621
X-GitHub-Login: ptarjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
> @@ -189,6 +188,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      # /build/source/folly/lang/Bits.h:494:10: warning: 'in' is used uninitialized [-Wuninitialized]
>      "lang_bits_test.BitsAllUintsTest/*.GetBitAtLE"
> +
> +    # times out under resource constraints
> +    "futures_retrying_test.RetryingTest.largeRetries"
> +
> +    # fails in containerized environments due to fork behavior
> +    "io_async_notification_queue_test.NotificationQueueTest.UseAfterFork"

It just timed out on my docker container. It seems to be a stress test.
