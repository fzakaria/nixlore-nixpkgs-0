From: "RafaelKr" <RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] update netbird server modules
Date: Wed, 08 Jul 2026 09:33:50 +0000
Message-ID: <487367.rc3542826318@nixpkgs.nixlore.dev>
In-Reply-To: <487367.patch.823ec28ef7b3@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev> <487367.patch.823ec28ef7b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367#discussion_r3542826318
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/management.nix b/nixos/modules/services/networking/netbird/management.nix
> @@ -75,7 +85,17 @@ let
>      Datadir = "${stateDir}/data";
>      DataStoreEncryptionKey = "very-insecure-key";

`"very-insecure-key"` is not valid base64 (it contains `-`). netbird base64-decodes this key (`util/crypt/crypt.go`, `NewFieldEncrypt`) and `log.Fatalf`s at startup, so any deployment that doesn't override the default already fails at runtime with a cryptic base64 error. Defaulting to `null` and asserting it is set turns that into a clear build-time error. (Also worth noting in the docs: netbird has no key-rotation command — the store is single-key AES-GCM — so the key must be chosen once with e.g. `openssl rand -base64 32` and kept stable.)

```suggestion
    DataStoreEncryptionKey = null;
```

and, in the `assertions` list:

```nix
{
  assertion = managementConfig.DataStoreEncryptionKey != null;
  message = ''
    services.netbird.server: settings.DataStoreEncryptionKey must be set.
    Generate a key with `openssl rand -base64 32` and provide it as a secret, e.g.
    settings.DataStoreEncryptionKey._secret = "/run/secrets/netbird-datastore-key".
  '';
}
```

*Implemented in [`ad57cf1`](https://github.com/RafaelKr/nixpkgs/commit/ad57cf1a7ade81760a9caf2fc5825f5cd18855c4) — cherry-pick-ready.*
