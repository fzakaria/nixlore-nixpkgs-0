From: "luizribeiro" <luizribeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: github-runner: __noChroot = true breaks Linux builds with sandbox = true
Date: Mon, 13 Apr 2026 22:42:26 +0000
Message-ID: <509758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509758
X-GitHub-Login: luizribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#506237 added `__noChroot = true` to the github-runner package to work around darwin sandbox test failures. However, `__noChroot` is set unconditionally — it applies to all platforms, not just darwin.

On Linux, where `sandbox = true` is the default, this causes the nix daemon to reject the derivation:

```
error: derivation '/nix/store/...-github-runner-2.333.1.drv' has '__noChroot' set,
but that's not allowed when 'sandbox' is 'true'
```

This means any NixOS system that includes `services.github-runners` cannot be built with the default sandbox setting.

**Proposed fix:**

Gate `__noChroot` behind a platform check so it only applies on darwin where the test failures occur. Note that `__noChroot = false` doesn't work — Nix coerces `false` to an empty string in the derivation env, and the daemon treats the *presence* of the `__noChroot` key (regardless of value) as "set". The fix would need to use the nullable attr name pattern or avoid setting `__noChroot` on non-darwin entirely.

cc @osnyx @veehaitch

---
GitHub: https://github.com/NixOS/nixpkgs/issues/509758
