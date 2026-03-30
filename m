From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vikunja: add user/group, allow secret management
Date: Mon, 30 Mar 2026 15:21:19 +0000
Message-ID: <499488.c4155880762@nixpkgs.nixlore.dev>
In-Reply-To: <499488@nixpkgs.nixlore.dev>
References: <499488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499488#issuecomment-4155880762
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have not seen your PR earlier.

We have fixed this internally by allowing vikunja to access stuff like 

```yaml
mailer:
  password:
    file: $CREDENTIALS_DIRECTORY/smtp.secret
```

and then systemd can provide that file from your agenix/sops/whatever via `LoadCredential`. Works very well.

has just been merged upstream, so we might basically want to update vikunja: https://github.com/go-vikunja/vikunja/pull/2486
