From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {maintainers,lib}/upgradeGroups: init
Date: Fri, 09 Oct 2026 20:58:42 +0000
Message-ID: <572185.c6089148671@nixpkgs.nixlore.dev>
In-Reply-To: <572185@nixpkgs.nixlore.dev>
References: <572185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572185#issuecomment-6089148671
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose that _would_ be slightly more intuitive? How about this: we declare anything under the `anonymous-` prefix reserved, and then have a helper in `lib` that can generate an anonymous update group:

```nix
meta = {
    ...
   updateGroup = lib.anonymousUpdateGroup "asdf"; # Resolves to { name = "anonymous-asdf"; prTitle = ... }
}
```

with some reasonably sane default `prTitle`?
