From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/n8n: handle _FILE env variables with systemd's LoadCredential
Date: Thu, 25 Dec 2025 11:20:48 +0000
Message-ID: <460626.rc2646881260@nixpkgs.nixlore.dev>
In-Reply-To: <460626.patch.6ef54c585b8a@nixpkgs.nixlore.dev>
References: <460626@nixpkgs.nixlore.dev> <460626.patch.6ef54c585b8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460626#discussion_r2646881260
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/n8n.nix b/nixos/tests/n8n.nix
> @@ -2,6 +2,8 @@
>  let
>    port = 5678;
>    webhookUrl = "http://example.com";
> +  testSecret = "test-encryption-key-12345";
> +  secretFile = "n8n-test-secret";

Adding a comment to warn readers about not doing this in their config would be nice.

Nit: you can write a text file directly to the nix store without linking it in /etc, you can remove `environment.etc."${secretFile"}.text = testSecret;` too. And later you can reference to it like: `N8N_ENCRYPTION_KEY_FILE = secretFile;`.

```suggestion
  # !!! Don't do this with real keys. The /nix store is world-readable!
  secretFile = toString (pkgs.writeText "n8n-encryption-key" "test-encryption-key-12345");
```
