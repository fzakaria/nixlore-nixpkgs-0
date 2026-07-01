From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: fix CUDAExecutionProvider loading error
Date: Wed, 01 Jul 2026 07:16:28 +0000
Message-ID: <536479.c4851392090@nixpkgs.nixlore.dev>
In-Reply-To: <536479@nixpkgs.nixlore.dev>
References: <536479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536479#issuecomment-4851392090
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, got it. This wouldn't have worked even with `include = [ ... ];` for instance?

Hmm, cool I actually wasn't aware of the `includes` option for `fetchpatch`. However, in this case I don't think so. Those commits upstream contain other changes even within that single file that we're changing `cmake/onnxruntime_providers_cuda.cmake`. I guess you could select a specific hunk with the `hunks` option to `fetchpatch`, but that feels like way overkill for such a simple diff.
