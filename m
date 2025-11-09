From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Hash overriding of fetcher-constructed FODs?
Date: Sun, 09 Nov 2025 13:15:25 +0000
Message-ID: <459651.c3508302202@nixpkgs.nixlore.dev>
In-Reply-To: <459651@nixpkgs.nixlore.dev>
References: <459651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459651#issuecomment-3508302202
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MattSturgeon Thank you for your feedback.

> To check my understanding:
>
>     * Currently, FOD packages have a `outputHash` attribute (accessible on the final package and its `finalAttrs`) and a `hash` argument, which is not accessible on the final package, which is overridable with `<pkg>.overrideAttrs`.

* All current FOD packages have a `outputHash` attribute, which is overridable as a `stdenv.mkDerivation` argument.
* All current fetchers I'm aware of takes the `hash` argument, but only some of them takes `outputHash` for compatibility purposes.
* For most fetchers, all hash-related arguments (including `outputHash`) are currently not overridable with `<pkg>.overrideAttrs`, and this does not contradict the fact that the `outputHash` passed to `stdenv.mkDerivation` is overridable. (Update: Fix typo ~`overrideHash`~ -> `outputHash`).

>
>     * `hash` and `outputHash` are usually identical,

Yes.

>     * ... unless the `hash` argument is an empty string, in which case `outputHash` is set to `lib.fakeHash`.

No. Current implementation tends to set `outputHash` to empty string and specify `outputHashAlgo = "sha256"`.

>     * If one was to override a FOD-package today, they would override the `outputHash` attribute manually.

PR #158968 adds the custom overrider `override` to the result FOD constructed by some fetchers include `fetchgit` and `fetchFromGitHub`, and they are currently overridden by said custom `override`. We can deprecate such custom override if we answer "yes" to Question 1.

For other fetchers, manually `<pkg>.overrideAttrs` to re-specify `outputHash*` and other affected attributes is the only way of overriding.
