From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Add wantedBy with multi-user.target for acme-order-renew-* services
Date: Sat, 25 Oct 2025 14:22:16 +0000
Message-ID: <454526.c3446758946@nixpkgs.nixlore.dev>
In-Reply-To: <454526@nixpkgs.nixlore.dev>
References: <454526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454526#issuecomment-3446758946
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a long-standing design consideration in the ACME module which has plagued us many times in the past, where the acquisition of certs before complete system start-up significantly slows down switch-to-configuration and system boot (#62958). In the case of NixOS containers, this can cause entire startup failures (#18440, #85794). As a result, and as per the work of #422076, we do our best to avoid blocking for cert renewal and expect services or their config modules to handle the hot reloading of certs. We would not want to introduce an explicit dependency on the ACME units to `multi-user.target`.

If your main use case is testing, I recommend taking a look at [how we wait for cert availability in the ACME test suite](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/acme/http01-builtin.nix#L40-L44). Essentially, you want to add your own target which requires the certs and then wait for that unit to succeed. I hope this is sufficient.
