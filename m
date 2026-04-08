From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive.withPackages: use new buildEnv (finalAttrs: ...), init texliveFullWithDocs
Date: Wed, 08 Apr 2026 21:28:05 +0000
Message-ID: <506700.rc3054276923@nixpkgs.nixlore.dev>
In-Reply-To: <506700.rc3053135009@nixpkgs.nixlore.dev>
References: <506700@nixpkgs.nixlore.dev> <506700.rc3053135009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506700#discussion_r3054276923
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix

> I'd also have to understand how it interacts with the very special, and intentionally hidden override that we use to build the formats.

Actually it doesn't.

The only thing that makes it "cleaner" from the `inherit` perspective is that it provides an `excludeArgNames` and implicitly does

```nix
removeAttrs args excludeArgNames // {
  # Arguments to update
}
```

so that you don't have to write that yourself.

It is totally fine to postpone the restructuring and leave the `lib.fix` as is.
