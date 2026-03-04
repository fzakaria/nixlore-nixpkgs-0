From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kiwix-serve: init module
Date: Wed, 04 Mar 2026 22:50:26 +0000
Message-ID: <496047.c4000794669@nixpkgs.nixlore.dev>
In-Reply-To: <496047@nixpkgs.nixlore.dev>
References: <496047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496047#issuecomment-4000794669
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we're doing this at runtime, I think we can just skip the `library.xml` and add the following to the beginning of the `start` script:

```
LIBRARY="$(mktemp -d)"
${lib.concatMapAttrsStringSep "\n" (name: path: ''
  ln -s -T ${lib.escapeShellArg path} "$LIBRARY"/${lib.escapeShellArg name}.zim
'') cfg.library}
```

Then I'd pass `"$LIBRARY"/*` to kiwix on start.

As far as I understand it, the main reason to have a `library.xml` is to:

1. Avoid some startup cost (no need to look at the actual ZIMs).
2. Potentially include additional metadata (e.g., where to download).
3. Avoid too many command-line arguments?

I mostly just a `library.xml` because I had all the information at build time and figured that I "might as well". I think if any of the above reasons apply to you, you'll probably want to manage your own library.
