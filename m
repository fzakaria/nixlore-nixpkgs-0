From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildPythonPackage: move assertions to `meta.problems` to optimise and expand coverage
Date: Tue, 20 Oct 2026 14:35:09 +0000
Message-ID: <576379.rc4326223720@nixpkgs.nixlore.dev>
In-Reply-To: <576379.rc4325536269@nixpkgs.nixlore.dev>
References: <576379@nixpkgs.nixlore.dev> <576379.rc4325536269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576379#discussion_r4326223720
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -475,6 +481,39 @@ lib.extendMkDerivation {
> [...]
> +                    (n: ''
> +                      - ${n}${
> +                        let
> +                          pos = if attrs.${n} or null != [ ] then unsafeGetAttrPos n attrs else null;
> +                        in
> +                        if pos != null then " at ${pos.file}:${toString pos.line}" else ""
> +                      }
> +                    '')

Applied.
