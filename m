From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/python: document fixed-point arguments (#271387)
Date: Sun, 26 Apr 2026 14:20:30 +0000
Message-ID: <477149.rc3143614012@nixpkgs.nixlore.dev>
In-Reply-To: <477149.patch.f8f04a972e3c@nixpkgs.nixlore.dev>
References: <477149@nixpkgs.nixlore.dev> <477149.patch.f8f04a972e3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477149#discussion_r3143614012
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md

Should we notify users about the inconsistency of installCheck-attributes?

`mk-python-derivation.nix` maps `check`-attributes it take to `installCheck`-attributes before passing down to `stdenv.mkDerivation`.
For example, `doCheck` for `buildPythonPackage` will need to be referenced as `finalAttrs.doInstallCheck`, and `nativeCheckInputs` as `finalAttrs.nativeInstallCheckInputs`.

The solution I propose is as follows:
- Pass `preCheck`/`postCheck` as `preIntsallCheck`/`postIstallCheck`, since they will be inside `finalAttrs.checkPhase`: PR #379637
- Teach `overridePythonAttrs` to redirect both `check`-attributes and `installCheck`-attributes to corresponding `installCheck`-attributes, and present both `previousPythonAttrs.nativeCheckInputs` and `previousPythonAttrs.nativeInstallCheckInputs` with the `nativeInstallCheckInputs` attribute value: PR #469804

But the ideas are not yet discussed and consensus is not yet reached.
