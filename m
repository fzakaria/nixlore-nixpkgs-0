From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/yggdrasil: refactor
Date: Thu, 08 Jan 2026 05:38:47 +0000
Message-ID: <444604.c3722035832@nixpkgs.nixlore.dev>
In-Reply-To: <444604@nixpkgs.nixlore.dev>
References: <444604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444604#issuecomment-3722035832
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke usage of module system priorities. For example, the following used to just evaluate to `ygg0`, but now the entire set priority information ends up in the yggdrasil configuration file, causing the service to fail to start.
```
nix-repl> config.services.yggdrasil.settings.IfName
{
  _type = "override";
  content = "ygg0";
  priority = 1000;
}
```
