From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pnpmConfigHook: fix with `__structuredAttrs = true`
Date: Fri, 05 Jun 2026 19:46:13 +0000
Message-ID: <528547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528547
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building a pnpm package with `pnpmConfigHook`, a `pnpmWorkspaces` list is declared, for which the hook will install the corresponding `node_modules`.

When `__structuredAttrs = false;`, `pnpmWorkspaces` is a space-separated string inside the sandbox. However, when `__structuredAttrs = true;`, it becomes an array, and, as such, `$pnpmWorkspaces` only returns the first element of the list.

See:

https://github.com/NixOS/nixpkgs/blob/891eaa77f0eed53352194677991bd30978f9b0ad/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh#L74-L79


> [!NOTE]
> This issue is already known to the `pnpmConfigHook` maintainers, but I created it so packages can reference this issue in TODO or FIXME messages for future changes.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/528547
