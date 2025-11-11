From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: Add services.nextcloud.settings.mail_* options
Date: Tue, 11 Nov 2025 06:29:38 +0000
Message-ID: <460529.c3515189409@nixpkgs.nixlore.dev>
In-Reply-To: <460529@nixpkgs.nixlore.dev>
References: <460529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460529#issuecomment-3515189409
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any reason to do this in `config` rather than reusing `settings`? That way, we don't have to set most of these options. I essentially have

```
{
  services.nextcloud.settings = {
      mail_smtpmode = "smtp";
      mail_smtphost = "XXX";
      mail_smtpport = 465;
      mail_smtptimeout = 60;
      mail_smtpsecure = "tls";
      mail_from_address = "nextcloud";
      mail_domain = "XXX";
      mail_smtpauth = true;
      mail_smtpauthtype = "LOGIN";
  };
}
```

Historically we've been trying to get rid of `config` in favor of going the rfc42-style approach. This unfortunately stalled at some point, but I don't think it's worth re-introducing this pattern for new stuff.

For the password we have two options:

* use the secret file as for everything else
* go for the services.netcloud.secretSttings (or whatever this was called) PR.
