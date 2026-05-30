From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/dovecot: warning asking to move global settings before `local_name` settings
Date: Sat, 30 May 2026 18:30:36 +0000
Message-ID: <525365.c4583730883@nixpkgs.nixlore.dev>
In-Reply-To: <525365@nixpkgs.nixlore.dev>
References: <525365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525365#issuecomment-4583730883
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rendering my config with #526068 results in the following:


```
dovecot_config_version = 2.4.2
dovecot_storage_version = 2.4.2
base_dir = /run/dovecot2
default_internal_group = dovecot2
default_internal_user = dovecot2
haproxy_trusted_networks = 10.100.0.0/24
lmtp_proxy = yes
login_proxy_max_disconnect_delay = 30 secs
login_trusted_networks = 10.100.0.0/24
mail_driver = maildir
mail_gid = dovemail
mail_home = /var/vmail/%{user | domain}/%{user | username}
mail_path = ~/maildir
mail_plugin_dir = /run/current-system/sw/lib/dovecot/modules

mail_prefetch_count = 32
mail_uid = dovemail
mailbox_list_utf8 = yes
maildir_copy_with_hardlinks = yes


sendmail_path = /run/wrappers/bin/sendmail



sieve_script_bin_path = /tmp/dovecot-%{user|username|lower}
ssl = required
ssl_cipher_list = EECDH+AESGCM:EDH+AESGCM
ssl_min_protocol = TLSv1.3
ssl_server_cert_file = /var/lib/acme/jappie.dev/fullchain.pem
ssl_server_key_file = /var/lib/acme/jappie.dev/key.pem
ssl_server_prefer_ciphers = server

auth_mechanisms = plain login
namespace inbox {
  inbox = yes
  mailbox All {
    auto = create
    special_use = \All
  }
  mailbox Archive {
    auto = create
    special_use = \Archive
  }
  mailbox Drafts {
    auto = create
    special_use = \Drafts
  }
  mailbox Flagged {
    auto = create
    special_use = \Flagged
  }
  mailbox Junk {
    auto = create
    special_use = \Junk
  }
  mailbox Sent {
    auto = create
    special_use = \Sent
  }
  mailbox Trash {
    auto = create
    special_use = \Trash
  }
}
passdb auth {
  driver = passwd-file
  passwd_file_path = /run/agenix/dovecot-passwd
}
protocol lmtp {
  hostname = jappie.dev
  postmaster_address = postmaster@jappie.dev
  mail_plugins {
    sieve = yes
  }
}
protocols = imap lmtp
service lmtp {
  user = dovemail
  unix_listener lmtp-postfix {
    group = postfix
    mode = 0660
    user = postfix
  }
}
service auth {
  unix_listener auth-sasl-postfix {
    group = postfix
    mode = 0660
    user = postfix
  }
  unix_listener auth-userdb {
    group = dovemail
    mode = 0660
    user = dovemail
  }
}
service anvil {
  unix_listener anvil {
    group = dovemail
    mode = 0660
  }
}
service imap-login {
  restart_request_count = 1
  inet_listener imap {
    port = 0
  }
  inet_listener imaps {
    haproxy = yes
    name = imap
    port = 993
    ssl = yes
  }
}
sieve_script after {
  path = /nix/store/6d6885cg16pwlbwizpijlkn5ra2pyvvk-after.sieve
}
```

@ju1m could you check if this solution works for you too?
