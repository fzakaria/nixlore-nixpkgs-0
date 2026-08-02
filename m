From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] networkmanager: 1.56.0 -> 1.58.0
Date: Sun, 02 Aug 2026 23:58:30 +0000
Message-ID: <548280.rc3700651210@nixpkgs.nixlore.dev>
In-Reply-To: <548280.patch.e0cdac98fae7@nixpkgs.nixlore.dev>
References: <548280@nixpkgs.nixlore.dev> <548280.patch.e0cdac98fae7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548280#discussion_r3700651210
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking/networkmanager.nix b/nixos/tests/networking/networkmanager.nix
> @@ -245,8 +245,8 @@ let
>            client.wait_for_unit("NetworkManager.service")
>            router.wait_for_unit("freeradius.service")
>            router.wait_for_unit("hostapd.service")
> -          router.wait_until_succeeds("journalctl -b --unit freeradius.service | grep \"Sent Access-Accept\"")
> -          router.wait_until_succeeds("journalctl -b --unit freeradius.service | grep \"TLS-Client-Cert-Common-Name := \\\"client1.example.com\\\"\"")
> +          router.wait_until_succeeds("journalctl -b --unit freeradius.service | grep -q 'Sent Access-Accept'")
> +          router.wait_until_succeeds("journalctl -b --unit freeradius.service | grep -q 'TLS-Client-Cert-Common-Name = \"client1.example.com\"'")

nit/fyi: `journalctl --grep` is a thing:

```suggestion
          router.wait_until_succeeds("journalctl -b --unit freeradius.service --grep 'Sent Access-Accept'")
          router.wait_until_succeeds("journalctl -b --unit freeradius.service --grep 'TLS-Client-Cert-Common-Name = \"client1.example.com\"'")
```
