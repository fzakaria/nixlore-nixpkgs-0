From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/firefox-syncserver: Crashes with Access denied for user 'firefox-syncserver'@'localhost'
Date: Thu, 06 Nov 2025 13:43:07 +0000
Message-ID: <455602.c3497326152@nixpkgs.nixlore.dev>
In-Reply-To: <455602@nixpkgs.nixlore.dev>
References: <455602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455602#issuecomment-3497326152
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is definitely something wrong with the unix_socket configuration. I had to do this to fix the issue:

```nix
services.firefox-syncserver = {
  settings = {
    # Override database URLs to use Unix socket for authentication
    # This allows the firefox-syncserver user to authenticate via unix_socket
    syncstorage.database_url = "mysql://firefox-syncserver@localhost/firefox_syncserver?socket=%2Frun%2Fmysqld%2Fmysqld.sock";
    tokenserver.database_url = "mysql://firefox-syncserver@localhost/firefox_syncserver?socket=%2Frun%2Fmysqld%2Fmysqld.sock";
  };
};
```
