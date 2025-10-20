From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: add wrapper helper
Date: Mon, 20 Oct 2025 07:41:02 +0000
Message-ID: <438728.r3355315184@nixpkgs.nixlore.dev>
In-Reply-To: <438728@nixpkgs.nixlore.dev>
References: <438728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438728#pullrequestreview-3355315184
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm pretty happy with this! The only suggestion I would have is to maybe keep some backwards compatibility with something like this:

```nix
assert
  (extraPackages == null)
  || lib.warn "Overriding television with the 'extraPackages' attribute is deprecated. Please use `television.withPackages (p: [ p.fd ...])` instead." true;

let
  television = rustPlatform.buildRustPackage { ... };
in

if extraPackages == null then television else television.withPackages (lib.const extraPackages)
```

Reviewed-by: getchoo <getchoo@users.noreply.github.com>
