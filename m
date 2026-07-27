From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wrappers: verify that capabilities strings are valid
Date: Mon, 27 Jul 2026 12:24:47 +0000
Message-ID: <502310.c5091253623@nixpkgs.nixlore.dev>
In-Reply-To: <502310@nixpkgs.nixlore.dev>
References: <502310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502310#issuecomment-5091253623
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As to general approach: We use `setcap` from `libcap`, so using `libcap` to validate our capability names seems appropriate.

Alternatively we could attempt to use `libcap_ng` with its python bindings (https://github.com/NixOS/nixpkgs/pull/546283), but that has some subtle differences in how it does cap naming (it omits the `cap_` prefix) and also needs splitting off the `+` suffixes before you are able to call `capng.capng_name_to_capability`. So having python instead of C is likely not worth the added fragility, and having a dedicated small C program using `libcap` is appropriate here imo.
