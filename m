From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modular-services: add user creation/spec support
Date: Fri, 06 Nov 2026 08:05:50 +0000
Message-ID: <579760.rc4490305731@nixpkgs.nixlore.dev>
In-Reply-To: <579760.rc4407213931@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev> <579760.rc4407213931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760#discussion_r4490305731
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/modular-service-compliance.nix b/pkgs/build-support/testers/modular-service-compliance.nix
> @@ -52,9 +94,173 @@ let
> [...]
> +    unsupported here, and is caught by testIdentityUnsupportedNull.
> +  */
> +  userSupport =
> +    let
> +      svc = evalResult.config.identity-plain or { };
> +      v = if svc ? identity then svc.identity.user else null;
> +    in
> +    (builtins.tryEval v).success && v != null;

So remove the success check or is there a way I can keep that?
