From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nzbget: configuration not respected
Date: Mon, 26 Jan 2026 06:33:28 +0000
Message-ID: <465880.c3798084831@nixpkgs.nixlore.dev>
In-Reply-To: <465880@nixpkgs.nixlore.dev>
References: <465880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465880#issuecomment-3798084831
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I've just been symlinking the nzbget config through agenix (mostly because I was too lazy to migrate it to nix when I originally made the switch), and this should still work just fine:

```nix
age.secrets.nzbget = {
  rekeyFile = secrets.nzbget;
  owner = config.services.nzbget.user;
  path = "/var/lib/nzbget/nzbget.conf";
};
```
