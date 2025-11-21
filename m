From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nano: refactor EDITOR out of nixos/environment
Date: Fri, 21 Nov 2025 13:39:03 +0000
Message-ID: <463568.c3563072974@nixpkgs.nixlore.dev>
In-Reply-To: <463568@nixpkgs.nixlore.dev>
References: <463568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463568#issuecomment-3563072974
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense, but will break user configuration in case they have set

```
programs.vim = {
  enable = true;
  defaultEditor = true;
};
```

After the update, an evaluation error will be thrown. It should be intended, but as we are getting closer to next release, we can't make such changes now.
