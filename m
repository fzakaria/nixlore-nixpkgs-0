From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildKernelModule: init
Date: Sun, 21 Sep 2025 06:53:33 +0000
Message-ID: <443122.c3315550292@nixpkgs.nixlore.dev>
In-Reply-To: <443122@nixpkgs.nixlore.dev>
References: <443122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443122#issuecomment-3315550292
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will the hook take care of adding `kernel.version` to the name, disabling `pic` hardening by default, and other things that we want to do here?

I am asking because I am not familiar with how hooks work on Nixpkgs. 

I would assume the scope of this builder function will increase over time.

> The Python and Rust ones cause issues when there are mixed languages/build systems involved

Kernel itself and Kernel modules are generally written in C, and if Rust dependencies are required, packages can pass `cargoDeps` to stdenv.mkDerivation.

I am not too worried about possible conflicts for now, and nor in the foreseeable future (5 years or so). Kernel community moves a lot slower, and I don't think they will suddenly throw another language in the mix. Rather, I expect Rust adoption in the kernel to grow.
