From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbit-manage: init module
Date: Tue, 07 Apr 2026 23:20:30 +0000
Message-ID: <495731.rc3048371053@nixpkgs.nixlore.dev>
In-Reply-To: <495731.patch.f3d6ad49a2fc@nixpkgs.nixlore.dev>
References: <495731@nixpkgs.nixlore.dev> <495731.patch.f3d6ad49a2fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495731#discussion_r3048371053
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/qbit-manage.nix b/nixos/tests/qbit-manage.nix
> @@ -0,0 +1,91 @@
> [...]
> +      qbittorrent = {
> +        enable = true;
> +        webuiPort = null;
> +        serverConfig.Preferences.WebUI = {
> +          Username = qbittorrent_user;
> +          # Default password: adminadmin
> +          Password_PBKDF2 = "@ByteArray(6DIf26VOpTCYbgNiO6DAFQ==:e6241eaAWGzRotQZvVA5/up9fj5wwSAThLgXI2lVMsYTu1StUgX9MgmElU3Sa/M8fs+zqwZv9URiUOObjqJGNw==)";
> +          Port = lib.mkDefault (toString qbittorrent_port);

```suggestion
          Port = qbittorrent_port;
```
