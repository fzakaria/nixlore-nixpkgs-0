From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: clarify how 26.05's wpa_supplicant changes affect the ctrl_interface
Date: Wed, 10 Jun 2026 05:57:00 +0000
Message-ID: <529993.rc3385847605@nixpkgs.nixlore.dev>
In-Reply-To: <529993.patch.b8f80210b18c@nixpkgs.nixlore.dev>
References: <529993@nixpkgs.nixlore.dev> <529993.patch.b8f80210b18c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529993#discussion_r3385847605
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
> @@ -360,6 +360,8 @@ See <https://github.com/NixOS/nixpkgs/issues/481673>.
> 
>    If client certificates, keys or other files are needed, these should be stored under `/etc/wpa_supplicant` and owned by `wpa_supplicant` to ensure the daemon can read them.
> 
> +  Similarly, the `ctrl_interface` directory set in `wpa_supplicant`'s conf must be writeable by the `wpa_supplicant` user so that the `wpa_supplicant` daemon can start successfully. Remove overwrites to the `ctrl_interface` set in an [extraConfig](#opt-networking.wireless.extraConfig) or in a `/etc/wpa_supplicant/imperative.conf`.

```suggestion
  Similarly, the `ctrl_interface` directory set in `wpa_supplicant`'s conf must be writeable by the `wpa_supplicant` user so that the `wpa_supplicant` daemon can start successfully. If you were changing `ctrl_interface` in [extraConfig](#opt-networking.wireless.extraConfig) or in `/etc/wpa_supplicant/imperative.conf`, please remove that line.
```
