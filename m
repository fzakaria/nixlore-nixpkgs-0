From: "Tenshock" <Tenshock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nvbroadcast: init at 1.5.2
Date: Sat, 25 Jul 2026 23:45:02 +0000
Message-ID: <538136.rc3651294851@nixpkgs.nixlore.dev>
In-Reply-To: <538136.rc3650148692@nixpkgs.nixlore.dev>
References: <538136@nixpkgs.nixlore.dev> <538136.rc3650148692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538136#discussion_r3651294851
X-GitHub-Login: Tenshock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/audiolab/default.nix b/pkgs/development/python-modules/audiolab/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +buildPythonPackage {
> +  pname = "audiolab";
> +  version = "0.5.1";
> +  format = "wheel";
> +
> +  src = fetchurl {
> +    url = "https://files.pythonhosted.org/packages/4e/4f/e80942de3c6f4338334473fe9d5cf19a07eee967306524fc9708b2336bb2/audiolab-0.5.1-py3-none-any.whl";

I will reply here for the 3 similar reviews. The main reasons are:
- wheels makes packaging much cheaper to build and maintain
- wheels are the primary supported distribution for python modules

However, I understand arguments against wheel-based packaging such as less supply-chain transparency, difficulties to patch, not quite nix philosophy, etc

I created the related PR: https://github.com/NixOS/nixpkgs/pull/545786

Now per package:
- `audiolab`: It's quite straight forward to build from source, so no problem
- `pyrnnoise`: straight forward as well
- `mediapipe` _-the real struggle-_: Building it from source requires a complex Bazel build, roughly 3.5 GiB of fetched build dependencies, and several patches to use Nix-provided Python, OpenCV, Node.js, and Yarn inside the sandbox. This makes the package substantially slower to build (_nine minutes_-ish on my AMD Ryzen AI 9 HX 370) and more expensive to maintain than using the upstream wheel.

We can continue the conversation here or directly in the related PR

I will rebase this PR accordingly when [the other one](https://github.com/NixOS/nixpkgs/pull/545786) will be merged.
