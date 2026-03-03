From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: build librusty_v8 from source
Date: Tue, 03 Mar 2026 08:08:38 +0000
Message-ID: <489526.c3989388116@nixpkgs.nixlore.dev>
In-Reply-To: <489526@nixpkgs.nixlore.dev>
References: <489526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489526#issuecomment-3989388116
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> rusty-v8> test dropped_context_slots_on_kept_context ... ok
> rusty-v8> test slots_auto_boxing ... ok
> rusty-v8> <unknown>:0: Uncaught bar
> rusty-v8> ../../../../third_party/libc++/src/include/__vector/vector.h:416: libc++ Hardening assertion __n < size() failed: vector[] index out of bounds
> on matching commit `08149363d40e02de8755090d6502cf4a4d5821c1`

I rebuilt again on a x86_64-linux machine without problems. Ofborg and nixpkgs-review agree.
@06kellyjac After re-reading the log, `Hardening assertion __n < size() failed: vector[] index out of bounds` is the relevant part. Do you have any special hardening options set that could cause this? As Ofborg builds without issues, I think there has to be something on your side.
