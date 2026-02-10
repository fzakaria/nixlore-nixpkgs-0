From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/mastodon: 'SMTP-AUTH requested but missing user name' with smtp.authenticate = false
Date: Tue, 10 Feb 2026 16:49:56 +0000
Message-ID: <489109.c3879312066@nixpkgs.nixlore.dev>
In-Reply-To: <489109@nixpkgs.nixlore.dev>
References: <489109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489109#issuecomment-3879312066
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably still need to specify the SMTP username? It's not always the same as `fromAddress`:

```nix
services.mastodon.smtp = {
  user = "myemail@mydomain.com";
  fromAddress = "myemail@mydomain.com";
  host = "localhost";
  port = 25;
  authenticate = false;
};
```

Or am I missing something and you don't need a username as you don't authenticate?
