From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive.withPackages: use new buildEnv (finalAttrs: ...), init texliveFullWithDocs
Date: Wed, 08 Apr 2026 21:32:55 +0000
Message-ID: <506700.rc3054306424@nixpkgs.nixlore.dev>
In-Reply-To: <506700.rc3053267895@nixpkgs.nixlore.dev>
References: <506700@nixpkgs.nixlore.dev> <506700.rc3053267895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506700#discussion_r3054306424
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix

> I left `withDocs`, `withSources` because they are not arguments.

Let's place `withDocs` and `withSources` in the set pattern as well.

Putting it inside the set pattern does not automatically add it to `args`, which is also why we need to `inherit` them. Keep them from the set pattern also does not prevent them from passing while passing the rest of the arguments. You need to use the `excludeDrvArgNames` of `lib.extendMkDerivation` or use the following `removeAttrs` pattern:

```nix
removeAttrs args [
  # Argument names to exclude
]
// {
  # Arguments to update
}
```
