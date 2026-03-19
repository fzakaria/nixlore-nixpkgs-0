From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Thu, 19 Mar 2026 22:23:19 +0000
Message-ID: <500271.c4093665173@nixpkgs.nixlore.dev>
In-Reply-To: <500271@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#issuecomment-4093665173
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just updated my mailserver to this PR (module) & https://github.com/NixOS/nixpkgs/pull/500892 (package) with the fix you suggested there regarding the pigeonhole build failure, and everything seems to run fine

my 'old' config (still using https://github.com/NixOS/nixpkgs/pull/410912) vs this PR:
```
$> diff -yW150 --suppress-common-lines --expand-tabs /tmp/dovecot.conf /nix/store/papbg091szvzdkblvgcs18gf32chh1s7-dovecot.conf
protocols = imap imap lmtp                                                |  protocols = imap lmtp
ssl_server_dh_file = /var/lib/dhparams/dovecot2.pem                       <
ssl_server_prefer_ciphers = server                                        /  ssl_server_prefer_ciphers = server
```
no clue where the double `imap` came from, but it's fixed now :p
and the removal of dh_file is expected of course
