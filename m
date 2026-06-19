From: "junglerobba" <junglerobba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prettier-java: init at 2.9.2
Date: Fri, 19 Jun 2026 16:13:38 +0000
Message-ID: <522821.c4753197244@nixpkgs.nixlore.dev>
In-Reply-To: <522821@nixpkgs.nixlore.dev>
References: <522821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522821#issuecomment-4753197244
X-GitHub-Login: junglerobba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should this be built as a standalone binary? The other prettier plugins can be used with the main prettier package like this:
```nix
  prettier = pkgs.prettier.override {
    plugins = [
       pkgs.prettier-plugin-go-template
       # this new one, should this work the same way?
       pkgs.prettier-plugin-java
    ];
  };
```
And then the prettier you get from that can just be used with the `--parser=java` flag out of the box.
