From: "RafaelKr" <RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] update netbird server modules
Date: Wed, 08 Jul 2026 09:42:50 +0000
Message-ID: <487367.rc3542882754@nixpkgs.nixlore.dev>
In-Reply-To: <487367.patch.823ec28ef7b3@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev> <487367.patch.823ec28ef7b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367#discussion_r3542882754
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/management.nix b/nixos/modules/services/networking/netbird/management.nix
> @@ -59,6 +63,12 @@ let
>        TimeBasedCredentials = false;
>      };

As @b12f correctly noted, shipping a default TURN server alongside the recommended native relay is wrong — and it also drags in two placeholder secrets (the `Turns` plaintext password and `Secret`) that trip the world-readable warnings on every relay-only setup, including the relay example in this PR's own `server.md`:

```
The TURNConfig.Secret is world-readable in the Nix Store, you should provide it as a _secret.
A TURNConfig.Turns password is world-readable in the Nix Store, you should provide it as a _secret.
```

Emptying `Turns` and nulling `Secret` fixes both: coturn overrides `Turns` via `server.nix` (`mkDefault`), and relay/no-TURN setups get a clean config. With `Secret = null` the existing `isString` world-readable check is already correct, so **no warning-gating is needed**. (For `TimeBasedCredentials`, add a small assertion that `Secret` is set when it is enabled.) A fuller alternative is to drop the whole `TURNConfig` block from the defaults and populate it only under the coturn branch — cleaner separation, but more invasive. The `Stuns` list must stay: STUN is needed for direct P2P even with the relay (the relay ships an embedded STUN on `:3478`, which the default `Stuns` entry targets).

```suggestion
    TURNConfig = {
      Turns = [ ];

      CredentialsTTL = "12h";
      Secret = null;
      TimeBasedCredentials = false;
    };
```

*Implemented in [`2a9d1aa`](https://github.com/RafaelKr/nixpkgs/commit/2a9d1aa21ce03182676a6ca6089f145f1c83ee4c) — cherry-pick-ready.*
