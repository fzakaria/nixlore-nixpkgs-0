From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.43.0 -> 0.44.1
Date: Mon, 01 Jun 2026 07:22:41 +0000
Message-ID: <525473.c4590393332@nixpkgs.nixlore.dev>
In-Reply-To: <525473@nixpkgs.nixlore.dev>
References: <525473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525473#issuecomment-4590393332
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On the other hand, if the CLI starts vendoring their own copy of `rg` (if they don't already), if that one is preferred and dynamically linked, then preferring the Nix store path would be a better option.

They already did in google-gemini/gemini-cli#25342. Specifically, the `rg-linux-x64` is static-pie linked, while the `rg-linux-arm64` is dynamically linked.

> Does it actually resolve the symlink? If not, then it should try to match against one of the profiles dirs, like /etc/profiles or /run/current-system or similar, no? Or for home-manager folks, a profile local to their $HOME.

Yes, it does. According to [the related code](https://github.com/google-gemini/gemini-cli/blob/v0.44.0/packages/core/src/tools/ripGrep.ts#L78-L88), `realPath` is an absolute path.
```ts
    // 3. Fallback: check system PATH
    const systemRg = resolveExecutable('rg');
    if (systemRg) {
      // Security: Validate the system executable to prevent Search Path Interruption.
      const realPath = resolveToRealPath(systemRg);

      if (isTrustedSystemPath(realPath)) {
        // Return absolute path to prevent re-resolution risk.
        return realPath;
      }
    }
```
