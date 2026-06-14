From: "logan12358" <logan12358@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Sun, 14 Jun 2026 10:59:34 +0000
Message-ID: <433247.c4701534311@nixpkgs.nixlore.dev>
In-Reply-To: <433247@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#issuecomment-4701534311
X-GitHub-Login: logan12358
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tnytown Hi there! Thanks for all of your work on this! I had a go updating to use the latest unreleased build123d changes - [branch here](https://github.com/logan12358/nixpkgs/tree/build123d). It seems to work, but there are a few quirks and bits I'm still unsure about:

* The build works without any LLVM stdenv. In the `ocp-sources` codegen step, libclang now uses GCC libcxx headers (I think...). I iterated a bunch on this and a lot of options ended up with mangling incompatibilities in various places. There might be room to make it clearer and simpler still!
* Build123d seems to now use `cadquery-ocp-novtk` (and I'm not sure if there's even an option to package it with VTK?)
* The `-novtk` variant here just comes from a patch, similar to the [upstream build script](https://github.com/CadQuery/ocp-build-system/blob/a6b1f3686f268ef1a42f3047ca01bc0aa9a60114/.github/actions/build-ocp/action.yml#L144)
* All the non-skipped tests pass (with a bit of a hack to use the "large" file for import test)
* I don't really understand how the new `cadquery-ocp-proxy` package is supposed to work, but we add it to satisfy dependencies of `ocpsvg` and `ocp-gordon`
* I can't easily test on anything besides x86_64-linux, so might have broken things for other platforms

With all these caveats, it might be better to wait for the next build123d release before trying to integrate it. But the branch is there if it's helpful :)
