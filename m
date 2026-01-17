From: "simonhollingshead" <simonhollingshead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onnxruntime: add pythonImportsCheckHook
Date: Sat, 17 Jan 2026 14:33:49 +0000
Message-ID: <481039.c3763928057@nixpkgs.nixlore.dev>
In-Reply-To: <481039@nixpkgs.nixlore.dev>
References: <481039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481039#issuecomment-3763928057
X-GitHub-Login: simonhollingshead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure this is correct.  I encountered this issue trying to personally package some of ONNX previously, perhaps half a year ago.

My personal experience was:

- On aarch64 ONLY, there is a codepath where CPU information is checked by reading /sys.
- Within the Nix sandbox for building and testing, the afore mentioned /sys/... paths are not present, causing test failures.
- Within an actual system which includes such a package, those paths are present and the code actually does work.
- This is also the reason why ONNX bugs exist for AWS Lambda (https://github.com/microsoft/onnxruntime/issues/10038) where they hide these paths entirely.
- As ugly as it is, I ended up conditionally disabling the import check based on the architecture since the actual result is *good*.

Also, as an aside, the git commit description which disables aarch64-linux says it disables aarch64-darwin.
