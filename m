From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart: 0.15.5 -> 0.16.10
Date: Mon, 15 Jun 2026 10:56:11 +0000
Message-ID: <531887.rc3412905885@nixpkgs.nixlore.dev>
In-Reply-To: <531887.rc3412598435@nixpkgs.nixlore.dev>
References: <531887@nixpkgs.nixlore.dev> <531887.rc3412598435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531887#discussion_r3412905885
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart/package.nix b/pkgs/by-name/st/stalwart/package.nix
> @@ -101,78 +142,43 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    #   right: 5
> +    "smtp::reporting::analyze::report_analyze"
> +    # flaky test: ... panicked at tests/src/smtp/queue/manager.rs:200:32: Expected rcpt b not found in [Recipient { address: "c", retry: Schedule { due: 1781399468, inner: 0 }, notify: Schedule { due: 1781399473, inner: 0 }, expires: Ttl(9), queue: QueueName([100, 101, 102, 97, 117, 108, 116, 0]), status: Scheduled, flags: 0, orcpt: None }]
> +    "smtp::queue::manager::queue_due"
> +    # flaky test: ... panicked at tests/src/smtp/queue/retry.rs:237:5: assertion `left == right` failed
>      #   left: [1, 2, 2]
> -    #  right: [1, 2, 3]
> +    #   right: [1, 2, 3]

I think this is the default output from the rust tests which add a space to align the values
