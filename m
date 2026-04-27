From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/python: document fixed-point arguments (#271387)
Date: Mon, 27 Apr 2026 15:40:01 +0000
Message-ID: <477149.rc3148488498@nixpkgs.nixlore.dev>
In-Reply-To: <477149.rc3143614012@nixpkgs.nixlore.dev>
References: <477149@nixpkgs.nixlore.dev> <477149.rc3143614012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477149#discussion_r3148488498
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md

> Should we notify users about the inconsistency of installCheck-attributes?

A similar topic was discussed in this PR [here](https://github.com/NixOS/nixpkgs/pull/477149#discussion_r2683473720). I think it can be extended to mention the current behavior.

> The solution I propose is as follows:
>   * Pass `preCheck`/`postCheck` as `preIntsallCheck`/`postIstallCheck`, since they will be inside `finalAttrs.checkPhase`: PR [buildPythonPackage: redirect pre/postCheck to pre/postInstallCheck #379637](https://github.com/NixOS/nixpkgs/pull/379637)
>  * Teach `overridePythonAttrs` to redirect both `check`-attributes and `installCheck`-attributes to corresponding `installCheck`-attributes, and present both `previousPythonAttrs.nativeCheckInputs` and `previousPythonAttrs.nativeInstallCheckInputs` with the `nativeInstallCheckInputs` attribute value: PR [<pkg>.overridePythonAttrs: take both `checkPhase` and `installCheckPhase` and pass `installCheckPhase` #469804](https://github.com/NixOS/nixpkgs/pull/469804)
>
> But the ideas are not yet discussed and consensus is not yet reached.

I think these PRs should modify the documentation if they change the behavior documented, but I'm not sure how can we enforce this.
