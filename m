From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otelgen: init at 0.5.2
Date: Sun, 01 Mar 2026 04:00:53 +0000
Message-ID: <453310.rc2868376021@nixpkgs.nixlore.dev>
In-Reply-To: <453310.patch.20de4388c9b8@nixpkgs.nixlore.dev>
References: <453310@nixpkgs.nixlore.dev> <453310.patch.20de4388c9b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453310#discussion_r2868376021
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otelgen/package.nix b/pkgs/by-name/ot/otelgen/package.nix

`-s` implies `-w` http://tip.golang.org/doc/go1.22#linker

```suggestion
  ldflags = [
    "-s"
    "-X=main.version=${finalAttrs.version}"
    "-X=main.commit=${finalAttrs.src.tag}"
    "-X=main.date=1970-01-01T00:00:00Z"
  ];
```
