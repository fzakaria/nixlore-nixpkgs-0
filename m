From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: netcat-openbsd
Date: Fri, 02 Jan 2026 18:05:59 +0000
Message-ID: <475983.c3705944898@nixpkgs.nixlore.dev>
In-Reply-To: <475983@nixpkgs.nixlore.dev>
References: <475983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475983#issuecomment-3705944898
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Moraxyc, after applying the necessary overlay, looks good:

```
% nix-store --query --requisites /run/current-system | cut -d- -f2- | sort | uniq | grep netcat && nc -z google.com 443
netcat-openbsd-1.234-1
Connection to google.com (142.250.69.174) 443 port [tcp/https] succeeded
```
