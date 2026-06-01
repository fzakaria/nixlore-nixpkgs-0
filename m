From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.43.0 -> 0.44.1
Date: Mon, 01 Jun 2026 05:20:17 +0000
Message-ID: <525473.c4589768062@nixpkgs.nixlore.dev>
In-Reply-To: <525473@nixpkgs.nixlore.dev>
References: <525473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525473#issuecomment-4589768062
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, looking at @taranarmo's suggestion again, it seems valid: it would add the Nix store as a trusted path just after the list of other paths, and before the "internal" paths.

However just replacing `"/sbin"` reads a little cryptic and feels brittle, so a better approach seems to be adding the store path as the first element (order doesn't seem to matter much here), so right after the line:

```ts
    const trustedPrefixes = [
```

That way at least the intent is more obvious.
