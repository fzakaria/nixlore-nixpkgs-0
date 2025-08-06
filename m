From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: Set DEPS_CLJ_TOOLS_VERSION
Date: Wed, 06 Aug 2025 06:44:50 +0000
Message-ID: <431336.c3157603860@nixpkgs.nixlore.dev>
In-Reply-To: <431336@nixpkgs.nixlore.dev>
References: <431336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431336#issuecomment-3157603860
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact, I think the failing test is explained by the fact that we set `DEPS_CLJ_TOOLS_DIR` to the nix store which makes the auto-installer fail because it's read only:

```
Exception in thread "main" java.io.FileNotFoundException: /nix/store/[...]-babashka-1.12.206/clojure_tools/TRANSACTION_START (Permission denied)
```

(The `FileNotFoundException` is a bit misleading here, note the "Permission denied" at the end of the line)

So a better approach would be to somehow get rid of setting `DEPS_CLJ_TOOLS_DIR`!
