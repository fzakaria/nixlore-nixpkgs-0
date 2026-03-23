From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/acme: automatic certificate renewal fails with outdated .lego files
Date: Mon, 23 Mar 2026 22:55:07 +0000
Message-ID: <448921.c4114230526@nixpkgs.nixlore.dev>
In-Reply-To: <448921@nixpkgs.nixlore.dev>
References: <448921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448921#issuecomment-4114230526
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just got a similar error message. Recently I've removed my ACME email by applying https://github.com/NixOS/nixpkgs/pull/489983 on top of unstable, that worked fined. Now after a system update, `acme-order-renew-gd.tchfoo.com-start` failed:

```console
Waiting to acquire lock in /run/acme/
+ set -euo pipefail
+ echo ***
+ cmp -s domainhash.txt certificates/domainhash.txt
+ '[' -e certificates/chat.tchfoo.com.key ']'
+ '[' -e certificates/chat.tchfoo.com.crt ']'
++ find accounts -name noemail@example.com.key
+ '[' -n accounts/acme-v02.api.letsencrypt.org/noemail@example.com/keys/noemail@example.com.key ']'
+ lego --accept-tos --path . --http --http.webroot /var/lib/acme/acme-challenge --server https://acme-v02.api.letsencrypt.org/directory --key-type ec256 -d chat.tchfoo.com renew --no-random-sleep --days 30
2026/03/23 23:37:03 [INFO] [chat.tchfoo.com] acme: renewalInfo endpoint indicates that renewal is not needed
2026/03/23 23:37:03 [INFO] [chat.tchfoo.com] acme: Trying renewal with 743 hours remaining
2026/03/23 23:37:03 [INFO] [chat.tchfoo.com] acme: Obtaining bundled SAN certificate
2026/03/23 23:37:03 [WARN] retry: acme: error: 403 :: urn:ietf:params:acme:error:unauthorized :: Could not validate ARI 'replaces' field :: requester account did not request the certificate being replaced by this order
2026/03/23 23:37:03 Post "https://acme-v02.api.letsencrypt.org/acme/new-order": POST https://acme-v02.api.letsencrypt.org/acme/new-order giving up after 1 attempt(s): acme: error: 403 :: urn:ietf:params:acme:error:unauthorized :: Could not validate ARI 'replaces' field :: requester account did not request the certificate being replaced by this order
+ is_expiration_skippable out/full.pem
+ pem=out/full.pem
+ [[ -e out/full.pem ]]
++ set -euxo pipefail
++ openssl x509 -noout -enddate
++ grep notAfter
++ sed -e 's/^notAfter=//'
+ expiration_line='Apr 23 21:38:36 2026 GMT'
+ [[ -n Apr 23 21:38:36 2026 GMT ]]
++ date -d 'Apr 23 21:38:36 2026 GMT' +%s
+ expiration_date=1776980316
++ date +%s
+ now=1774305423
+ expiration_s=2674893
+ expiration_days=30
+ [[ 30 -gt 30 ]]
+ exit 11
```

However many others have worked (this one had the user provided email set in the logs that I marked with `***`):
```console
Waiting to acquire lock in /run/acme/
+ set -euo pipefail
+ echo ***
+ cmp -s domainhash.txt certificates/domainhash.txt
+ '[' -e certificates/gd.tchfoo.com.key ']'
+ '[' -e certificates/gd.tchfoo.com.crt ']'
++ find accounts -name ***.key
+ '[' -n accounts/acme-v02.api.letsencrypt.org/***/keys/***.key ']'
+ lego --accept-tos --path . --email *** --http --http.webroot /var/lib/acme/acme-challenge --server https://acme-v02.api.letsencrypt.org/directory --key-type ec256 -d gd.tchfoo.com renew --no-random-sleep --days 30
2026/03/15 23:46:54 [INFO] [gd.tchfoo.com] acme: renewalInfo endpoint indicates that renewal is not needed
2026/03/15 23:46:54 [gd.tchfoo.com] The certificate expires in 74 days, the number of days defined to perform the renewal is 30: no renewal.
+ mv domainhash.txt certificates/
+ touch out/acme-success
+ cmp -s certificates/gd.tchfoo.com.crt out/fullchain.pem
+ for fixpath in out certificates
+ '[' -d out ']'
+ chmod -R u=rwX,g=rX,o= out
+ chown -R acme:shared out
+ for fixpath in out certificates
+ '[' -d certificates ']'
+ chmod -R u=rwX,g=rX,o= certificates
+ chown -R acme:shared certificates
+ chmod -R u=rwX,g=,o= accounts/.
```

(possibly https://github.com/NixOS/nixpkgs/pull/479209 could be related? I only suspect it because it recently got merged)

Setting `security.acme.defaults.extraLegoRenewFlags = [ "--ari-disable" ];` fixes this, as suggested in https://github.com/NixOS/nixpkgs/issues/448921#issuecomment-3394284319.
