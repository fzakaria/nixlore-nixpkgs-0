From: "msackman" <msackman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: roundcube: skin css is not compiled
Date: Mon, 19 Oct 2026 08:01:08 +0000
Message-ID: <573585.c6262536810@nixpkgs.nixlore.dev>
In-Reply-To: <573585@nixpkgs.nixlore.dev>
References: <573585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573585#issuecomment-6262536810
X-GitHub-Login: msackman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very interesting. Are you "devel_mode" at all? my `/nix/store/9qjdqqpv19a7vp02jq5fh8j2jnpw2z57-roundcube-1.7.4/skins/elastic/templates/includes/layout.html` contains
```html
        <roundcube:if condition="config:devel_mode" />
                <link rel="stylesheet/less" href="/styles/styles.less">
                <roundcube:link rel="stylesheet/less" href="/styles/print.less" condition="env:action == 'print'" />
                <script src="/deps/less.min.js" data-env="development"></script>
        <roundcube:else />
                <link rel="stylesheet" href="/styles/styles.css">
                <roundcube:link rel="stylesheet" href="/styles/print.css" condition="env:action == 'print'" />
        <roundcube:endif />
```
It seems there's some difference between how the html templates are being rendered, and this is all I can find that looks a half-likely explanation.
