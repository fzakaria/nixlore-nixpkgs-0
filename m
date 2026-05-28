From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/dovecot: warning asking to move global settings before `local_name` settings
Date: Thu, 28 May 2026 22:21:42 +0000
Message-ID: <525365.c4568816284@nixpkgs.nixlore.dev>
In-Reply-To: <525365@nixpkgs.nixlore.dev>
References: <525365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525365#issuecomment-4568816284
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mhhh. That's an interesting case that I didn't know about. You can try this, which should order them correctly:

```nix
{
  services.dovecot2.settings = {
    ssl_server_cert_file = "/var/lib/acme/example.org/fullchain.pem";
    ssl_server_key_file = "/var/lib/acme/example.org/key.pem";

    "zz-local_name mail.example.edu" = {
      _section.type = "local_name";
      ssl_server_cert_file = "/var/lib/acme/example.edu/fullchain.pem";
      ssl_server_key_file = "/var/lib/acme/example.edu/key.pem";
    };
  };
}
```

However, yeah, there should probably be more complex auto-ordering that just does the right thing. Right now this only exists for dovecot_storage_version and dovecot_config_version.
