From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wrappers: migrate to use overlayfs
Date: Mon, 02 Nov 2026 08:10:59 +0000
Message-ID: <570566.rc4440105677@nixpkgs.nixlore.dev>
In-Reply-To: <570566.patch.a78cfb76617d@nixpkgs.nixlore.dev>
References: <570566@nixpkgs.nixlore.dev> <570566.patch.a78cfb76617d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570566#discussion_r4440105677
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
> @@ -333,30 +300,48 @@ in
>        ];
>        serviceConfig.RestrictSUIDSGID = false;
>        serviceConfig.Type = "oneshot";

```suggestion
      serviceConfig.RemainAfterExit = true;
      serviceConfig.Type = "oneshot";
```
Fix duplicate mount on boot.
